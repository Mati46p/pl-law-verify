import PlLaw.Ext

/-! DU/2019/1579: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1579
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2015/122" => .obowiazujacy
  | "DU/2018/1592" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1996/622"⟩, ⟨30, "DU/1989/163"⟩, ⟨37, "DU/1989/163"⟩, ⟨54, "DU/2014/40"⟩, ⟨132, "DU/1966/151"⟩, ⟨135, "DU/1997/553"⟩, ⟨136, "DU/1997/602"⟩, ⟨145, "DU/2001/627"⟩, ⟨146, "DU/2013/21"⟩, ⟨148, "DU/2013/21"⟩, ⟨149, "DU/2013/21"⟩, ⟨150, "DU/2013/21"⟩, ⟨154, "DU/2013/21"⟩, ⟨189, "DU/2001/627"⟩, ⟨229, "DU/2013/888"⟩, ⟨243, "DU/2013/888"⟩, ⟨257, "DU/2018/1592"⟩, ⟨265, "DU/1990/95"⟩, ⟨267, "DU/2014/40"⟩, ⟨297, "DU/2015/122"⟩, ⟨332, "DU/1966/151"⟩, ⟨332, "DU/2013/21"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1579
