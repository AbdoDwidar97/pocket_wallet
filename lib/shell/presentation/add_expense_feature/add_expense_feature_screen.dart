import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:pocket_wallet/core/navigation/arguments/add_expense_screen_args.dart';
import 'package:pocket_wallet/core/models/expense_type.dart';
import 'package:pocket_wallet/shell/presentation/widgets/common/app_text_field.dart';
import 'package:pocket_wallet/shell/presentation/widgets/common/loading_overlay.dart';
import 'package:pocket_wallet/shell/presentation/widgets/common/primary_button.dart';
import 'package:pocket_wallet/shell/presentation/widgets/common/segmented_toggle.dart';
import 'package:pocket_wallet/shell/utils/app_colors.dart';
import 'package:pocket_wallet/shell/utils/helpers/ui_helpers.dart';
import '../../../core/presentation/add_expense_feature/add_expense_feature_bloc.dart';
import '../../../core/presentation/add_expense_feature/add_expense_feature_event.dart';
import '../../../core/presentation/add_expense_feature/add_expense_feature_state.dart';
import 'widgets/transaction_preview_card.dart';

class AddExpenseFeatureScreen extends StatefulWidget {
  final AddExpenseScreenArgs args;

  const AddExpenseFeatureScreen({super.key, required this.args});

  @override
  State<AddExpenseFeatureScreen> createState() => _AddExpenseFeatureScreenState();
}

class _AddExpenseFeatureScreenState extends State<AddExpenseFeatureScreen> {
  int _transactionTypeIndex = 0; // 0 for Expense, 1 for Income
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _dateTextEditingController = TextEditingController(text: DateFormat('MM/dd/yyyy').format(DateTime.now()));
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _amountController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddExpenseFeatureBloc()
        ..add(InitEvent(widget.args.expenseType)),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, size: 20),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'New Transaction',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                widget.args.expenseType == ExpenseType.monthExpense
                    ? 'Monthly Expenses'
                    : 'Cash Reserve',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        body: BlocBuilder<AddExpenseFeatureBloc, AddExpenseFeatureState>(
          builder: (context, state) {
            return Stack(
              children: [
                SingleChildScrollView(
                  padding: UiHelpers.screenPadding(),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                      Text(
                        'TRANSACTION TYPE',
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                      UiHelpers.verticalSpace(0.01),
                      SegmentedToggle(
                        labels: const ['Expense', 'Income'],
                        icons: const [Icons.arrow_drop_down, Icons.arrow_drop_up],
                        selectedBackgroundColors: const [
                          AppColors.expenseContainer,
                          AppColors.incomeContainer,
                        ],
                        selectedForegroundColors: const [
                          AppColors.expenseText,
                          AppColors.incomeText,
                        ],
                        selectedIndex: _transactionTypeIndex,
                        onChanged: (index) {
                          setState(() {
                            _transactionTypeIndex = index;
                          });
                        },
                      ),
                      UiHelpers.verticalSpace(0.03),
                      AppTextField(
                        label: 'Amount',
                        hintText: '\$ 0.00',
                        controller: _amountController,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        validator: (value) {
                          final amount = double.tryParse(value ?? '');
                          if (amount == null || amount <= 0) {
                            return 'Amount should have a valid positive value';
                          }
                          return null;
                        },
                      ),
                      UiHelpers.verticalSpace(0.03),
                      AppTextField(
                        label: 'Date',
                        controller: _dateTextEditingController,
                        readOnly: true,
                        suffixIcon: const Icon(Icons.calendar_today_outlined),
                      ),
                      UiHelpers.verticalSpace(0.03),
                      AppTextField(
                        label: 'Description',
                        hintText: 'What\'s this for?',
                        controller: _descriptionController,
                        maxLines: 3,
                      ),
                      UiHelpers.verticalSpace(0.03),
                      ListenableBuilder(
                        listenable: Listenable.merge([_amountController, _descriptionController]),
                        builder: (context, _) {
                          return TransactionPreviewCard(
                            isExpense: _transactionTypeIndex == 0,
                            amountText: _amountController.text.isEmpty ? '0.00' : _amountController.text,
                            descriptionText: _descriptionController.text.isEmpty ? 'What\'s this for?' : _descriptionController.text,
                          );
                        }
                      ),
                      UiHelpers.verticalSpace(0.03),
                      PrimaryButton(
                        text: 'Save Transaction',
                        onPressed: () {
                          if (_formKey.currentState?.validate() ?? false) {
                            final amount = double.tryParse(_amountController.text) ?? 0.0;
                            
                            context.read<AddExpenseFeatureBloc>().add(SaveTransactionEvent(
                              amount: amount,
                              description: _descriptionController.text,
                              isExpense: _transactionTypeIndex == 0,
                            ));
                          }
                        },
                      ),
                      UiHelpers.verticalSpace(0.02),
                    ],
                  ),
                 ),
                ),
                if (state.isLoading) LoadingOverlay(),
              ],
            );
          },
        ),
      ),
    );
  }
}
