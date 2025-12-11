import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/model.producto.dart';
import '../viewmodels/viewmodel.product.dart';

class AddProductPage extends StatefulWidget {
  final Product? editProduct;

  const AddProductPage({super.key, this.editProduct});

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController titleCtrl;
  late TextEditingController descCtrl;
  late TextEditingController priceCtrl;
  late TextEditingController imageCtrl;
  late TextEditingController categoryCtrl;

  @override
  void initState() {
    super.initState();
    final p = widget.editProduct;
    titleCtrl = TextEditingController(text: p?.title ?? '');
    descCtrl = TextEditingController(text: p?.description ?? '');
    priceCtrl = TextEditingController(text: p?.price.toString() ?? '');
    imageCtrl = TextEditingController(text: p?.image ?? '');
    categoryCtrl = TextEditingController(text: p?.category ?? '');
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<ProductViewModel>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.editProduct == null
            ? "Agregar Producto"
            : "Editar Producto"),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(controller: titleCtrl, decoration: const InputDecoration(labelText: "Título")),
              TextFormField(controller: descCtrl, decoration: const InputDecoration(labelText: "Descripción")),
              TextFormField(controller: priceCtrl, decoration: const InputDecoration(labelText: "Precio"), keyboardType: TextInputType.number),
              TextFormField(controller: imageCtrl, decoration: const InputDecoration(labelText: "URL de Imagen")),
              TextFormField(controller: categoryCtrl, decoration: const InputDecoration(labelText: "Categoría")),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final product = Product(
                      id: widget.editProduct?.id ?? 0,
                      title: titleCtrl.text,
                      description: descCtrl.text,
                      price: double.parse(priceCtrl.text),
                      image: imageCtrl.text,
                      category: categoryCtrl.text,
                    );

                    if (widget.editProduct == null) {
                      await vm.addProduct(product);
                    } else {
                      await vm.updateProduct(product);
                    }
                    Navigator.pop(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo),
                child: Text(widget.editProduct == null
                    ? "Guardar"
                    : "Actualizar"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
