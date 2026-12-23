import PlLaw.Ext

/-! DU/2019/1696: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1696
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/195" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2005/759" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1243" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2019/848" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2024/731" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2019/848"⟩, ⟨10, "DU/2009/1240"⟩, ⟨26, "DU/2003/873"⟩, ⟨33, "DU/1997/776"⟩, ⟨35, "DU/2019/848"⟩, ⟨37, "DU/2011/1243"⟩, ⟨47, "DU/2019/848"⟩, ⟨70, "DU/1960/168"⟩, ⟨72, "DU/1960/168"⟩, ⟨91, "DU/2024/731"⟩, ⟨95, "DU/1997/776"⟩, ⟨96, "DU/2005/759"⟩, ⟨97, "DU/2015/1240"⟩, ⟨98, "DU/2003/873"⟩, ⟨99, "DU/1989/195"⟩, ⟨100, "DU/1997/776"⟩, ⟨101, "DU/1997/776"⟩, ⟨128, "DU/1974/141"⟩, ⟨164, "DU/1960/168"⟩, ⟨188, "DU/2002/1204"⟩, ⟨198, "DU/1998/1118"⟩, ⟨216, "DU/2002/1270"⟩, ⟨237, "DU/1960/168"⟩, ⟨255, "DU/1960/168"⟩, ⟨261, "DU/2009/1240"⟩, ⟨267, "DU/2014/1146"⟩, ⟨268, "DU/2022/1079"⟩, ⟨274, "DU/2018/2192"⟩, ⟨276, "DU/2024/731"⟩, ⟨310, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1696
