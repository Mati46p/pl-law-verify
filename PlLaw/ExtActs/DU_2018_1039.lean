import PlLaw.Ext

/-! DU/2018/1039: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1039
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/2067" => .uchylony
  | "DU/2017/2200" => .uchylony
  | "DU/2017/2211" => .uchylony
  | "DU/2017/2418" => .obowiazujacy
  | "DU/2017/43" => .uchylony
  | "DU/2017/708" => .obowiazujacy
  | "DU/2017/768" => .obowiazujacy
  | "DU/2017/978" => .uchylony
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/12" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/475" => .uchylony
  | "DU/2018/508" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/697" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2018/79" => .obowiazujacy
  | "DU/2018/800" => .uchylony
  | "DU/2018/957" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/708"⟩, ⟨0, "DU/2018/138"⟩, ⟨0, "DU/2018/1000"⟩, ⟨76, "DU/1990/179"⟩, ⟨77, "DU/2018/650"⟩, ⟨77, "DU/2018/723"⟩, ⟨77, "DU/2018/771"⟩, ⟨77, "DU/2018/1000"⟩, ⟨77, "DU/1997/926"⟩, ⟨78, "DU/2001/1148"⟩, ⟨79, "DU/2018/12"⟩, ⟨79, "DU/2018/79"⟩, ⟨79, "DU/2018/138"⟩, ⟨79, "DU/2018/650"⟩, ⟨79, "DU/2001/1371"⟩, ⟨87, "DU/2018/650"⟩, ⟨87, "DU/2018/697"⟩, ⟨87, "DU/2001/1381"⟩, ⟨114, "DU/2009/11"⟩, ⟨115, "DU/2017/2418"⟩, ⟨115, "DU/2018/138"⟩, ⟨115, "DU/2018/650"⟩, ⟨115, "DU/2018/728"⟩, ⟨115, "DU/2018/957"⟩, ⟨115, "DU/2011/151"⟩, ⟨116, "DU/2018/650"⟩, ⟨116, "DU/2018/723"⟩, ⟨116, "DU/2018/1000"⟩, ⟨116, "DU/2016/1947"⟩, ⟨118, "DU/2017/708"⟩, ⟨118, "DU/2017/768"⟩, ⟨126, "DU/2018/12"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨76, "DU/2017/2067"⟩, ⟨77, "DU/2018/800"⟩, ⟨78, "DU/2018/475"⟩, ⟨79, "DU/2017/2200"⟩, ⟨87, "DU/2017/2211"⟩, ⟨114, "DU/2017/43"⟩, ⟨115, "DU/2017/978"⟩, ⟨116, "DU/2018/508"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1039
