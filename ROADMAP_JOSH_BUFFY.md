# Roadmap — josh-buffy

## Estado

Actualizado: 2026-12-09

- `[x]` Completo y comprobado en el repositorio o en su configuración.
- `[~]` Parcial: hay implementación o documentación, pero falta verificar el resultado operativo.
- `[ ]` Pendiente o sin evidencia suficiente.

El estado describe lo que se pudo comprobar en el código y la documentación local. No se verificó acceso a la infraestructura de producción ni se enviaron webhooks reales.

## Objetivo

Integrar GitHub y automatizar tareas editoriales usando Buffy, el bot de Open Journals, para el flujo editorial de JOSH.

## B0 — Identificar y validar upstream

- [~] Contrastar la documentación de instalación de Buffy con el origen canónico. La documentación local describe cómo desplegar una bifurcación y los remotos apuntan a `openjournals/buffy`; falta confirmar el proceso concreto de instalación de JOSS.
- [~] Verificar licencia, lenguaje/runtime, release y modelo de despliegue. Comprobados MIT, Ruby (`.ruby-version` 4.0.2; CI en Ruby 3.4 y 4.0) y despliegue documentado con Heroku, Redis y `cloc`. No se encontró una versión etiquetada ni una política de release que confirmar.
- [x] Registrar upstream y SHA: `https://github.com/openjournals/buffy.git`, `99787a1ca9a46d6c3d7bf5f6660340585a656634`. El SHA coincide con `main` upstream y con `josh-journal/buffy`.
- [x] Ejecutar las pruebas upstream y levantar una instancia local. Suite ejecutada en Docker sobre este mismo SHA: 729 ejemplos, 0 fallos; Compose arrancó web, worker y Redis, y `/status` respondió. El smoke test usó valores de ejemplo; no valida credenciales ni webhooks reales.
- [~] Mapear comandos y eventos webhook. Hay catálogo de responders y documentación; el filtro acepta `issues` e `issue_comment`. Falta comprobar el flujo JOSH de extremo a extremo y confirmar si se necesita un comando explícito de compilación.

**Aceptación:** baseline identificada; URL, SHA, suite y arranque local verificados. Falta validar el flujo editorial real de JOSH.

## B1 — Bifurcar y configurar

- [x] Mantener la bifurcación `josh-journal/buffy`, con `openjournals/buffy` configurado como upstream remoto.
- [x] Conservar los avisos y la licencia MIT del upstream (`LICENSE` presente).
- [ ] Añadir `UPSTREAM.md` con instrucciones para sincronizar la bifurcación y registrar divergencias.
- [x] Dockerizar Buffy para desarrollo y servidor con `Dockerfile` y `docker-compose.yml`: Puma, Sidekiq y Redis persistente; imagen construida y arranque comprobado. El puerto web queda ligado a localhost por defecto para usarlo detrás de un proxy HTTPS.
- [~] Configurar JOSH para producción/staging. Hay `settings-production.yml` y configuraciones de desarrollo/pruebas; no se comprobó una configuración de staging ni la configuración efectiva de JOSH.
- [~] Configurar el repositorio de reviews y el webhook. La documentación explica cómo configurarlos, pero no se verificó una URL de despliegue ni un webhook real conectado al repositorio de JOSH.
- [~] Revisar permisos mínimos de GitHub. La guía documenta scopes para un token personal; no se encontró configuración de una GitHub App ni evidencia de que los permisos estén limitados y validados para JOSH.
- [~] Mantener secretos fuera del código. La configuración lee credenciales desde variables de entorno y `.env` está ignorado por Git; falta comprobar la configuración del gestor de secretos del despliegue.

**Aceptación:** pendiente hasta verificar una entrega de prueba autenticada en el entorno previsto.

## B2 — Validar el flujo editorial

- [~] Probar eventos de pre-review y review. El filtro y los responders existen; falta una prueba integrada con los eventos y repositorios reales de JOSH.
- [~] Probar asignación de editor. Existe el responder y su spec; falta validación del webhook en el entorno de destino.
- [~] Probar listado/invitación de revisores según disponibilidad upstream. Hay responders, documentación y specs; falta probar permisos y resultado en el repositorio real.
- [ ] Probar comandos de compilación y reporte de fallos. No se confirmó un comando de compilación específico en el inventario actual.
- [~] Probar transiciones de estado y notificaciones. Hay responders de etiquetas y comentarios; falta validar el ciclo completo y sus notificaciones con eventos reales.
- [ ] Probar errores de permisos, eventos duplicados y reintentos. No se encontró evidencia de idempotencia validada; además, `BuffyWorker` declara `retry: false`.
- [x] Documentar los responders/comandos disponibles en la documentación del proyecto. Falta complementar el catálogo con las decisiones y comandos específicos de JOSH cuando se cierre el flujo.

**Aceptación:** pendiente hasta completar y registrar una prueba integrada auditable.

## B3 — Flujo de hardware

- [ ] Decidir y documentar si el flujo de JOSH requiere comandos específicos para hardware.
- [~] Priorizar checklists y plantillas antes de crear comandos propios. Buffy ya ofrece responders genéricos de checklist/plantillas; aún no se ha definido el checklist de hardware de JOSH.
- [ ] Si la decisión lo requiere, implementar comandos mínimos para metadatos de artefactos o estado del checklist.
- [ ] Si se implementan comandos, añadir sus pruebas y documentación.
- [~] Mantener compatibilidad con los comandos upstream. La bifurcación está en el mismo SHA que upstream; volver a comprobarlo al introducir cambios locales.

**Aceptación:** pendiente de la decisión sobre requisitos de hardware; no añadir complejidad antes de esa decisión.

## B4 — Operaciones y mantenimiento

- [~] Añadir logs estructurados y alertas de errores. Existe un módulo de logging; no se verificaron formato estructurado, alertas ni destino de logs en producción.
- [ ] Documentar la rotación de secretos.
- [ ] Documentar replay y recuperación de webhooks fallidos.
- [~] Fijar dependencias y revisar avisos de seguridad. Existe `Gemfile.lock` y CI ejecuta RSpec en varias versiones de Ruby; falta establecer una revisión periódica de avisos y mantener actualizadas las dependencias.
- [ ] Definir backup de responsables, mantenimiento y proceso de release.

**Aceptación:** pendiente hasta documentar y probar diagnóstico y recuperación operacional.

## Próximos pasos para cerrar el roadmap

1. Crear `.env` desde `.env.example` y sustituir los valores de ejemplo por credenciales reales, sin versionar el archivo.
2. Confirmar con JOSH el repositorio de reviews, los permisos requeridos y si hacen falta comandos de compilación o hardware.
3. Configurar staging y validar allí un webhook autenticado y el flujo editorial completo antes de producción.
4. Resolver idempotencia/reintentos y completar procedimientos de operaciones.
