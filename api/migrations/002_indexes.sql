-- 002_indexes.sql
-- Performance indexes

CREATE INDEX idx_users_company_role ON users(company_id, role);
CREATE INDEX idx_customers_company_name ON customers(company_id, name);
CREATE INDEX idx_projects_company_status ON projects(company_id, status);
CREATE INDEX idx_quotes_company_status ON quotes(company_id, status);
CREATE INDEX idx_quotes_project ON quotes(project_id);
CREATE INDEX idx_quote_items_quote_id ON quote_items(quote_id);
CREATE INDEX idx_quote_item_hardware_item ON quote_item_hardware(quote_item_id);
CREATE INDEX idx_hardware_company_ref ON hardware_items(company_id, ref_code);
CREATE INDEX idx_hardware_company_line ON hardware_items(company_id, line_name);
CREATE INDEX idx_price_tables_company_status ON price_tables(company_id, status);
CREATE INDEX idx_price_items_price_table ON price_table_items(price_table_id);
CREATE INDEX idx_purchase_lists_quote ON purchase_lists(quote_id);
CREATE INDEX idx_purchase_items_list_id ON purchase_list_items(purchase_list_id);
CREATE INDEX idx_cut_plans_quote ON cut_plans(quote_id);
CREATE INDEX idx_cut_plan_items_cut_plan_id ON cut_plan_items(cut_plan_id);
CREATE INDEX idx_audit_logs_entity ON audit_logs(company_id, entity_type, entity_id);
