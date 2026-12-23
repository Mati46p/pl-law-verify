import PlLaw.Ext

/-! DU/2007/493: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_493
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/865" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/455" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/1996/622"⟩, ⟨9, "DU/2001/627"⟩, ⟨12, "DU/2013/21"⟩, ⟨15, "DU/2017/1566"⟩, ⟨19, "DU/2001/811"⟩, ⟨25, "DU/2008/865"⟩, ⟨26, "DU/2011/981"⟩, ⟨30, "DU/2013/455"⟩, ⟨33, "DU/2011/1367"⟩, ⟨35, "DU/2011/1368"⟩, ⟨41, "DU/2002/558"⟩, ⟨43, "DU/2001/18"⟩, ⟨46, "DU/2001/627"⟩, ⟨49, "DU/2004/880"⟩, ⟨59, "DU/2004/880"⟩, ⟨60, "DU/2001/627"⟩, ⟨70, "DU/2001/627"⟩, ⟨71, "DU/2001/627"⟩, ⟨73, "DU/2001/627"⟩, ⟨74, "DU/2001/627"⟩, ⟨75, "DU/2001/627"⟩, ⟨78, "DU/2004/880"⟩, ⟨79, "DU/2004/880"⟩, ⟨80, "DU/2008/1227"⟩, ⟨81, "DU/2008/1227"⟩, ⟨82, "DU/2008/1227"⟩, ⟨83, "DU/1991/131"⟩, ⟨85, "DU/2001/627"⟩, ⟨126, "DU/2001/627"⟩, ⟨132, "DU/2001/627"⟩, ⟨139, "DU/2001/627"⟩, ⟨144, "DU/2001/627"⟩, ⟨158, "DU/1960/168"⟩, ⟨170, "DU/2001/627"⟩, ⟨174, "DU/2001/627"⟩, ⟨182, "DU/2001/627"⟩, ⟨186, "DU/2001/627"⟩, ⟨202, "DU/2001/627"⟩, ⟨206, "DU/2001/627"⟩, ⟨214, "DU/2001/627"⟩, ⟨229, "DU/2001/627"⟩, ⟨246, "DU/2001/627"⟩, ⟨252, "DU/1960/168"⟩, ⟨270, "DU/1964/93"⟩, ⟨279, "DU/1997/926"⟩, ⟨288, "DU/2001/627"⟩, ⟨331, "DU/2001/627"⟩, ⟨343, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨83, "DU/2001/1229"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_493
