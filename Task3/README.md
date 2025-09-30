## Технологический радар
### Quadrants

Adopt (внедрить/стандарт)

Trial (пилот)

Assess (изучить)

Hold (ограничить/выводить)

### 1. Data & Storage

Adopt:

Объектное хранилище (S3/Blob/GCS) + Lakehouse (Delta/Iceberg/Parquet) -> поддержка масштабирования отчётности, дешёвое хранение, SLA на Gold-слой.

CDC (Debezium) -> оперативный перенос транзакционных данных в Lakehouse.

Trial:

Data Mesh (data products как единица интеграции) -> независимое развитие доменов.

Assess:

Vector DB для ML/BI use cases (Pinecone/FAISS/Chroma).

Hold:

Монолитный SQL Server DWH (2008) -> использовать только read-only, выводить.

### 2. Integration & Processing

Adopt:

Kafka + Schema Registry -> событийная интеграция, независимость доменов.

Airflow + dbt -> стандарт пайплайнов ETL/ELT и управления трансформациями.

Trial:

Event Mesh (multi-cloud/pub-sub fabric) -> интеграция будущих бизнесов.

Hold:

Apache Camel ESB -> ограничить область применения, постепенно выводить.

### 3. Analytics & BI

Adopt:

BI Semantic Layer (Power BI/Looker Semantic/SSAS Tabular) -> быстрые отчёты, единый язык метрик.

Data Catalog + Lineage (Purview/Collibra/OpenLineage) -> ускорение поиска и доверие к данным.

Trial:

Self-service portal (Next.js + API Gateway) -> масштабируемая витрина данных.

Assess:

Embedded analytics (Dashboards in финтех/мед UI) -> снижение фрагментации.

### 4. Security & Governance

Adopt:

IAM + ABAC/RLS/CLS -> соблюдение регуляций (медицинские/финансовые данные).

Data Quality (Great Expectations) -> качество витрин.

Trial:

Clean Rooms / Secure Data Sharing -> работа с фармой/электроникой.

Hold:

Ручные политики доступа на уровне приложений.

### 5. AI/ML

Adopt:

Feature Store + MLflow/Model Registry -> консистентность фич и моделей.

Trial:

MLOps (CI/CD моделей) -> независимый цикл развития ИИ-домена.

Assess:

Федеративное обучение / PETs (Privacy Enhancing Tech) -> для работы с PHI.

## Роадмап изменений
### Этап 1. (0–3 мес) — Подготовка платформы и интеграции

Действия:

Развёртывание Lakehouse (S3+Delta/Iceberg).

Настройка Kafka+Schema Registry для событий доменов.

CDC (Debezium) из SQL Server 2008 (только чтение).

Базовый Data Catalog и IAM/ABAC.

Бизнес-эффект:

Устранение узкого горла DWH.

Быстрый доступ к данным (hours -> minutes).

Ответственные: Data Platform Team.

Ресурсы: Облачное хранилище, Kafka-кластер, лицензия Catalog.

### Этап 2. (3–6 мес) — Доменные витрины и качество

Действия:

Создание Gold Data Products для финтех- и клинических KPI.

Внедрение dbt + Airflow для пайплайнов.

Data Quality rules (Great Expectations).

Semantic Layer для BI.

Бизнес-эффект:

Быстрая отчётность (отчёты -> минуты).

Повышение доверия к данным, снижение ошибок.

Ответственные: Domain Data Teams (финтех, клиники).

Ресурсы: dbt Cloud/Core, Airflow, BI-семантика.

Этап 3. (6–9 мес) — Self-service и независимость доменов

Действия:

Запуск портала самообслуживания (UI + API Gateway).

ABAC/RLS на уровне BI + каталога.

MDM сервис для унификации идентификаторов.

FinOps-мониторинг (cost dashboards, алерты).

Бизнес-эффект:

Независимое развитие доменов.

Контроль затрат и прозрачная аналитика.

Ответственные: Data Governance + Platform Engineering.

Ресурсы: API Gateway, OPA, FinOps tooling.

### Этап 4. (9–12 мес) — Инновации и партнёры

Действия:

Feature Store + MLflow/Registry для ИИ.

Clean Rooms / data-sharing с фармой и электроникой.

Event Mesh расширение для новых бизнесов.

Замена первых PowerBuilder UI на новые веб-интерфейсы.

Бизнес-эффект:

Новые сервисы (ИИ, партнёрские интеграции).

Снижение зависимости от легаси.

Ответственные: AI/ML Team, Partner Integration.

Ресурсы: MLflow, Feature Store, Data Sharing infra.

### Обоснование изменений

Lakehouse и Kafka -> решают проблему производительности и позволяют строить отчёты в разы быстрее -> бизнес получает управленческие данные «почти в реальном времени».

Data Mesh и Gold-витрины -> снимают нагрузку с центрального DWH, ускоряют запуск новых продуктов (финтех-продукты, ИИ-модули).

Self-service портал -> снижает нагрузку на IT, бизнес сам формирует отчёты -> ускорение решений и снижение затрат.

ABAC/RLS/De-ID -> критично для регуляторного соответствия (медицина, финансы).

Feature Store и Clean Rooms -> открывают путь к новым источникам выручки: партнёрские фарма- и IoT-интеграции.

FinOps наблюдаемость -> экономия бюджета, предсказуемость затрат.

Вывод легаси (PowerBuilder, SQL Server, Camel) -> уменьшение технического долга и затрат на поддержку.