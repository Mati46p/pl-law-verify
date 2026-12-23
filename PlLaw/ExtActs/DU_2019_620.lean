import PlLaw.Ext

/-! DU/2019/620: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_620
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/1351" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2017/2003" => .uchylony
  | "DU/2018/1355" => .uchylony
  | "DU/2018/1417" => .uchylony
  | "DU/2018/2187" => .uchylony
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2018/2244" => .obowiazujacy
  | "DU/2018/2286" => .uchylony
  | "DU/2018/2354" => .obowiazujacy
  | "DU/2018/2386" => .uchylony
  | "DU/2019/212" => .uchylony
  | "DU/2019/298" => .uchylony
  | "DU/2019/326" => .obowiazujacy
  | "DU/2019/381" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2018/2243"⟩, ⟨6, "DU/2018/2354"⟩, ⟨6, "DU/2019/326"⟩, ⟨6, "DU/1997/939"⟩, ⟨12, "DU/1997/939"⟩, ⟨13, "DU/2018/2243"⟩, ⟨13, "DU/2019/326"⟩, ⟨13, "DU/1997/939"⟩, ⟨13, "DU/2012/855"⟩, ⟨15, "DU/2011/1175"⟩, ⟨18, "DU/2011/1175"⟩, ⟨21, "DU/2001/1351"⟩, ⟨23, "DU/2015/1844"⟩, ⟨27, "DU/2015/1844"⟩, ⟨37, "DU/2015/1844"⟩, ⟨38, "DU/2015/1844"⟩, ⟨41, "DU/2018/2243"⟩, ⟨41, "DU/2018/2244"⟩, ⟨41, "DU/2005/1538"⟩, ⟨43, "DU/2005/1538"⟩, ⟨47, "DU/2005/1538"⟩, ⟨49, "DU/2018/2215"⟩, ⟨49, "DU/2018/2243"⟩, ⟨49, "DU/2018/2244"⟩, ⟨49, "DU/2004/1546"⟩, ⟨50, "DU/2004/1546"⟩, ⟨51, "DU/2004/1546"⟩, ⟨54, "DU/2019/326"⟩, ⟨54, "DU/2018/2243"⟩, ⟨54, "DU/2006/1119"⟩, ⟨54, "DU/2005/1537"⟩, ⟨55, "DU/2015/1844"⟩, ⟨58, "DU/2006/1119"⟩, ⟨59, "DU/2006/1119"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/2018/2187"⟩, ⟨13, "DU/2018/2386"⟩, ⟨15, "DU/2017/2003"⟩, ⟨21, "DU/2019/212"⟩, ⟨23, "DU/2019/381"⟩, ⟨41, "DU/2018/2286"⟩, ⟨49, "DU/2018/1355"⟩, ⟨54, "DU/2019/298"⟩, ⟨54, "DU/2018/1417"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_620
