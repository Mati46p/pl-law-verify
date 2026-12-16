import PlLaw.Ext

/-! DU/2023/1273: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1273
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1995/243" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/619" => .obowiazujacy
  | "DU/2011/168" => .obowiazujacy
  | "DU/2011/322" => .obowiazujacy
  | "DU/2015/1358" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2015/881" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2023/1273" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/2022/1079"⟩, ⟨79, "DU/1960/168"⟩, ⟨82, "DU/2015/222"⟩, ⟨91, "DU/2009/1240"⟩, ⟨96, "DU/1997/553"⟩, ⟨97, "DU/2004/880"⟩, ⟨98, "DU/2011/322"⟩, ⟨99, "DU/2001/811"⟩, ⟨100, "DU/1985/49"⟩, ⟨101, "DU/1995/243"⟩, ⟨102, "DU/2015/881"⟩, ⟨103, "DU/2002/1661"⟩, ⟨158, "DU/1960/168"⟩, ⟨178, "DU/1960/168"⟩, ⟨180, "DU/1960/168"⟩, ⟨181, "DU/2002/1270"⟩, ⟨198, "DU/1964/93"⟩, ⟨262, "DU/1989/104"⟩, ⟨265, "DU/1989/104"⟩, ⟨343, "DU/2002/1270"⟩, ⟨369, "DU/1960/168"⟩, ⟨421, "DU/2006/1635"⟩, ⟨424, "DU/2006/1658"⟩, ⟨431, "DU/2011/168"⟩, ⟨443, "DU/2009/1240"⟩, ⟨444, "DU/2023/1273"⟩, ⟨444, "DU/2015/1358"⟩, ⟨444, "DU/2009/619"⟩, ⟨447, "DU/2023/1273"⟩, ⟨447, "DU/2009/619"⟩, ⟨448, "DU/2023/1273"⟩, ⟨448, "DU/2009/619"⟩, ⟨450, "DU/2023/1273"⟩, ⟨459, "DU/2023/1273"⟩, ⟨459, "DU/2015/1358"⟩, ⟨460, "DU/2023/1273"⟩, ⟨462, "DU/2015/222"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1273
