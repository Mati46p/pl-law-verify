import PlLaw.Ext

/-! DU/2021/1718: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1718
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/27" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/625" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2022/2375" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/1991/131"⟩, ⟨20, "DU/1991/131"⟩, ⟨42, "DU/2008/1227"⟩, ⟨48, "DU/1960/168"⟩, ⟨75, "DU/2005/565"⟩, ⟨98, "DU/1985/91"⟩, ⟨98, "DU/2015/222"⟩, ⟨99, "DU/1995/713"⟩, ⟨107, "DU/2022/2375"⟩, ⟨108, "DU/2004/880"⟩, ⟨167, "DU/2004/880"⟩, ⟨168, "DU/1997/553"⟩, ⟨168, "DU/1997/724"⟩, ⟨168, "DU/2004/880"⟩, ⟨192, "DU/2004/880"⟩, ⟨193, "DU/1997/553"⟩, ⟨199, "DU/1985/91"⟩, ⟨246, "DU/1991/27"⟩, ⟨268, "DU/1991/27"⟩, ⟨346, "DU/1966/151"⟩, ⟨393, "DU/2002/1679"⟩, ⟨402, "DU/1997/926"⟩, ⟨407, "DU/2004/880"⟩, ⟨424, "DU/2008/1227"⟩, ⟨448, "DU/1997/926"⟩, ⟨455, "DU/2004/625"⟩, ⟨471, "DU/2004/622"⟩, ⟨480, "DU/2004/622"⟩, ⟨481, "DU/2004/622"⟩, ⟨487, "DU/2004/622"⟩, ⟨488, "DU/2004/622"⟩, ⟨503, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1718
