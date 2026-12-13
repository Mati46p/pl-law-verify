import PlLaw.Ext

/-! DU/2007/493: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_493
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1156" => .uchylony
  | "DU/2001/1229" => .uchylony
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2001/811" => .obowiazujacy
  | "DU/2001/84" => .uchylony
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2002/1433" => .uchylony
  | "DU/2002/1671" => .uchylony
  | "DU/2002/558" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2004/1266" => .uchylony
  | "DU/2004/2087" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2004/962" => .uchylony
  | "DU/2005/1087" => .obowiazujacy
  | "DU/2005/1184" => .obowiazujacy
  | "DU/2005/1462" => .obowiazujacy
  | "DU/2005/2008" => .uchylony
  | "DU/2005/2019" => .uchylony
  | "DU/2005/435" => .uchylony
  | "DU/2005/60" => .uchylony
  | "DU/2005/954" => .obowiazujacy
  | "DU/2006/1042" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/1834" => .obowiazujacy
  | "DU/2006/360" => .obowiazujacy
  | "DU/2006/63" => .obowiazujacy
  | "DU/2006/693" => .uchylony
  | "DU/2006/857" => .uchylony
  | "DU/2006/902" => .uchylony
  | "DU/2007/233" => .uchylony
  | "DU/2007/251" => .uchylony
  | "DU/2007/252" => .uchylony
  | "DU/2007/276" => .uchylony
  | "DU/2007/287" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2006/1042"⟩, ⟨9, "DU/1996/622"⟩, ⟨10, "DU/2001/627"⟩, ⟨22, "DU/2001/811"⟩, ⟨31, "DU/2005/1184"⟩, ⟨31, "DU/2006/1834"⟩, ⟨33, "DU/2001/43"⟩, ⟨38, "DU/2002/558"⟩, ⟨38, "DU/2002/676"⟩, ⟨38, "DU/2006/360"⟩, ⟨38, "DU/2006/1410"⟩, ⟨41, "DU/2001/18"⟩, ⟨42, "DU/1991/444"⟩, ⟨46, "DU/2004/880"⟩, ⟨46, "DU/2005/954"⟩, ⟨46, "DU/2005/1087"⟩, ⟨47, "DU/2004/880"⟩, ⟨58, "DU/2004/880"⟩, ⟨63, "DU/2001/627"⟩, ⟨64, "DU/2001/627"⟩, ⟨65, "DU/2001/627"⟩, ⟨67, "DU/2004/880"⟩, ⟨70, "DU/2001/627"⟩, ⟨126, "DU/2001/627"⟩, ⟨151, "DU/2002/1360"⟩, ⟨172, "DU/1964/93"⟩, ⟨180, "DU/1997/926"⟩, ⟨224, "DU/1991/335"⟩, ⟨225, "DU/2005/1462"⟩, ⟨225, "DU/2006/63"⟩, ⟨225, "DU/1995/78"⟩, ⟨230, "DU/2001/627"⟩, ⟨253, "DU/2004/880"⟩, ⟨253, "DU/2005/954"⟩, ⟨253, "DU/2005/1087"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨9, "DU/2005/2008"⟩, ⟨10, "DU/2006/902"⟩, ⟨13, "DU/2007/251"⟩, ⟨13, "DU/2001/628"⟩, ⟨18, "DU/2005/2019"⟩, ⟨18, "DU/2001/1229"⟩, ⟨22, "DU/2007/233"⟩, ⟨26, "DU/2001/84"⟩, ⟨27, "DU/2004/94"⟩, ⟨28, "DU/2007/252"⟩, ⟨28, "DU/2002/1433"⟩, ⟨30, "DU/2002/1671"⟩, ⟨31, "DU/2004/962"⟩, ⟨32, "DU/2006/693"⟩, ⟨32, "DU/2000/1156"⟩, ⟨33, "DU/2006/857"⟩, ⟨41, "DU/2007/276"⟩, ⟨42, "DU/2005/435"⟩, ⟨151, "DU/2004/2087"⟩, ⟨180, "DU/2005/60"⟩, ⟨224, "DU/2007/287"⟩, ⟨225, "DU/2004/1266"⟩, ⟨230, "DU/2006/902"⟩, ⟨250, "DU/2005/2019"⟩, ⟨250, "DU/2001/1229"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_493
