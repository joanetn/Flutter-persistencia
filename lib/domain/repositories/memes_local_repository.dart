import 'package:memelab/data/models/plantilla_dto.dart';
import 'package:memelab/data/models/usuario_dto.dart';
import 'package:memelab/data/services/memes_local_service.dart';

import '../../domain/models/plantilla.dart';
import '../../domain/models/usuario.dart';
import '../../domain/repositories/memes_repository.dart';

class MemesLocalRepository implements MemesRepository {
  const MemesLocalRepository(this._servicio);

  final MemesLocalService _servicio;

  @override
  Future<List<Plantilla>> obtenerPlantillas() async {
    final dtos = await _servicio.leerPlantillas();
    return List.unmodifiable(dtos.map(_aPlantilla));
  }

  @override
  Future<Usuario?> buscarUsuario(String apodo, String correo) async {
    final apodoBuscado = apodo.trim().toLowerCase();
    final correoBuscado = correo.trim().toLowerCase();
    final dtos = await _servicio.leerUsuarios();
    for (final dto in dtos) {
      if (dto.alias == apodoBuscado &&
          dto.email.toLowerCase() == correoBuscado) {
        return _aUsuario(dto);
      }
    }
    return null;
  }
  Plantilla _aPlantilla(PlantillaDto dto) => Plantilla(
    id: dto.codigo.toString(),
    nombre: dto.titulo,
    imagenUrl: dto.url,
  );

  Usuario _aUsuario(UsuarioDto dto) => Usuario(
    id: dto.codigo.toString(),
    apodo: dto.alias,
    nombre: dto.nombre,
    correo: dto.email,
  );
  // ... _aPlantilla y _aUsuario como antes
}


