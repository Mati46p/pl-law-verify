import PlLaw.Ext

/-! DU/1995/713: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_713
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/226" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1718" => .obowiazujacy
  | "DU/2025/1795" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/2021/1718"⟩, ⟨11, "DU/2021/1718"⟩, ⟨29, "DU/2004/880"⟩, ⟨81, "DU/1985/91"⟩, ⟨154, "DU/1960/168"⟩, ⟨209, "DU/2025/1795"⟩, ⟨223, "DU/2021/1718"⟩, ⟨236, "DU/2004/880"⟩, ⟨237, "DU/1960/168"⟩, ⟨295, "DU/2018/646"⟩, ⟨371, "DU/2020/2320"⟩, ⟨434, "DU/1964/93"⟩, ⟨442, "DU/1984/268"⟩, ⟨526, "DU/1998/1016"⟩, ⟨635, "DU/1997/555"⟩, ⟨683, "DU/2019/125"⟩, ⟨684, "DU/2013/628"⟩, ⟨685, "DU/2013/628"⟩, ⟨686, "DU/2013/628"⟩, ⟨698, "DU/2013/628"⟩, ⟨762, "DU/2025/1795"⟩, ⟨952, "DU/1960/168"⟩, ⟨953, "DU/1960/168"⟩, ⟨954, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1015, "DU/1959/226"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_713
