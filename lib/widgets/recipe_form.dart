import 'package:material_ui/material_ui.dart';

class RecipeForm extends StatefulWidget {
  const RecipeForm({super.key});

  @override
  State<RecipeForm> createState() => _RecipeFormState();
}

class _RecipeFormState extends State<RecipeForm> {
  final _formKey = GlobalKey<FormState>();
  final _recipeNameController = TextEditingController();
  final _authorController = TextEditingController();
  final _imageUrlController = TextEditingController();
  final _recipeDescriptionController = TextEditingController();

  @override
  void dispose() {
    _recipeNameController.dispose();
    _authorController.dispose();
    _imageUrlController.dispose();
    _recipeDescriptionController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    // TODO: guardar la receta con los valores de los controladores.
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Add New Recipe',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _recipeNameController,
              label: 'Recipe Name',
              errorMessage: 'Please enter a recipe name',
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _authorController,
              label: 'Author',
              errorMessage: 'Please enter an author',
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _imageUrlController,
              label: 'Image URL',
              errorMessage: 'Please enter an image URL',
              keyboardType: TextInputType.url,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _recipeDescriptionController,
              label: 'Recipe Description',
              errorMessage: 'Please enter a recipe description',
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _submit, child: const Text('Submit')),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String errorMessage,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.deepPurple),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Colors.deepPurple),
        ),
      ),
      validator: (value) =>
          (value == null || value.trim().isEmpty) ? errorMessage : null,
    );
  }
}
