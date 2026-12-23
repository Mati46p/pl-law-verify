import PlLaw.Ext

/-! DU/2009/1316: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1316
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/17" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/420" => .uchylony
  | "DU/1996/661" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/518" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1113" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/654" => .uchylony
  | "DU/2000/959" => .obowiazujacy
  | "DU/2001/1300" => .uchylony
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2001/470" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/665" => .uchylony
  | "DU/2002/694" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1505" => .uchylony
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/1667" => .uchylony
  | "DU/2005/1019" => .uchylony
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/625" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2007/1238" => .obowiazujacy
  | "DU/2007/328" => .obowiazujacy
  | "DU/2007/450" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2005/1538"⟩, ⟨0, "DU/2006/708"⟩, ⟨0, "DU/2006/1119"⟩, ⟨354, "DU/1996/661"⟩, ⟨354, "DU/1997/518"⟩, ⟨354, "DU/1998/1113"⟩, ⟨354, "DU/2002/1271"⟩, ⟨354, "DU/1991/17"⟩, ⟨355, "DU/1992/86"⟩, ⟨356, "DU/1994/591"⟩, ⟨360, "DU/1997/348"⟩, ⟨368, "DU/1997/934"⟩, ⟨372, "DU/1997/939"⟩, ⟨388, "DU/2007/1238"⟩, ⟨388, "DU/2000/959"⟩, ⟨391, "DU/2000/1099"⟩, ⟨443, "DU/2001/470"⟩, ⟨444, "DU/2001/1351"⟩, ⟨462, "DU/2004/1205"⟩, ⟨462, "DU/2005/1538"⟩, ⟨462, "DU/2006/1119"⟩, ⟨465, "DU/2005/1537"⟩, ⟨482, "DU/2006/1119"⟩, ⟨482, "DU/2007/272"⟩, ⟨482, "DU/2007/328"⟩, ⟨487, "DU/2005/1539"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨355, "DU/2000/654"⟩, ⟨356, "DU/2002/694"⟩, ⟨357, "DU/2001/1300"⟩, ⟨357, "DU/1995/420"⟩, ⟨360, "DU/2006/625"⟩, ⟨368, "DU/2004/1667"⟩, ⟨372, "DU/2002/665"⟩, ⟨388, "DU/2007/450"⟩, ⟨391, "DU/2005/1019"⟩, ⟨438, "DU/2003/1505"⟩, ⟨458, "DU/2003/1151"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1316
