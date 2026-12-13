import PlLaw.Ext

/-! DU/2018/1356: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1356
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2017/1260" => .uchylony
  | "DU/2017/2222" => .uchylony
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1039" => .obowiazujacy
  | "DU/2018/1114" => .uchylony
  | "DU/2018/12" => .obowiazujacy
  | "DU/2018/1314" => .uchylony
  | "DU/2018/1344" => .uchylony
  | "DU/2018/1351" => .uchylony
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/685" => .obowiazujacy
  | "DU/2018/755" => .uchylony
  | "DU/2018/771" => .obowiazujacy
  | "DU/2018/799" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/1199"⟩, ⟨33, "DU/1966/151"⟩, ⟨36, "DU/2018/12"⟩, ⟨36, "DU/2018/138"⟩, ⟨36, "DU/2018/159"⟩, ⟨36, "DU/2018/317"⟩, ⟨36, "DU/1985/60"⟩, ⟨39, "DU/2018/650"⟩, ⟨39, "DU/2018/685"⟩, ⟨39, "DU/2018/771"⟩, ⟨39, "DU/2018/1000"⟩, ⟨39, "DU/1997/348"⟩, ⟨51, "DU/1997/602"⟩, ⟨52, "DU/2000/1321"⟩, ⟨53, "DU/2001/627"⟩, ⟨65, "DU/2018/1039"⟩, ⟨65, "DU/2009/11"⟩, ⟨70, "DU/2018/317"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1344"⟩, ⟨33, "DU/2018/1314"⟩, ⟨36, "DU/2017/2222"⟩, ⟨39, "DU/2018/755"⟩, ⟨51, "DU/2017/1260"⟩, ⟨52, "DU/2018/1351"⟩, ⟨53, "DU/2018/799"⟩, ⟨65, "DU/2018/1114"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1356
