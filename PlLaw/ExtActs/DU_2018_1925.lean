import PlLaw.Ext

/-! DU/2018/1925: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1925
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2017/1257" => .uchylony
  | "DU/2017/1368" => .uchylony
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1076" => .obowiazujacy
  | "DU/2018/149" => .obowiazujacy
  | "DU/2018/1510" => .uchylony
  | "DU/2018/1515" => .obowiazujacy
  | "DU/2018/1532" => .obowiazujacy
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/1552" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/511" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/1076"⟩, ⟨0, "DU/2018/1544"⟩, ⟨0, "DU/2018/1629"⟩, ⟨0, "DU/2018/1669"⟩, ⟨0, "DU/1999/636"⟩, ⟨6, "DU/2018/1000"⟩, ⟨6, "DU/2018/1076"⟩, ⟨6, "DU/1997/776"⟩, ⟨7, "DU/2018/1515"⟩, ⟨7, "DU/2018/1532"⟩, ⟨7, "DU/2018/1544"⟩, ⟨7, "DU/2018/1552"⟩, ⟨7, "DU/2018/1669"⟩, ⟨7, "DU/2004/2135"⟩, ⟨24, "DU/2018/149"⟩, ⟨24, "DU/2018/650"⟩, ⟨24, "DU/2018/1544"⟩, ⟨24, "DU/2018/1629"⟩, ⟨24, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1368"⟩, ⟨6, "DU/2018/511"⟩, ⟨7, "DU/2018/1510"⟩, ⟨24, "DU/2017/1257"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1925
