import PlLaw.Ext

/-! DU/2017/1215: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1215
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/131" => .obowiazujacy
  | "DU/1995/243" => .obowiazujacy
  | "DU/2007/493" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1068" => .obowiazujacy
  | "DU/2014/1133" => .obowiazujacy
  | "DU/2014/1789" => .uchylony
  | "DU/2015/1320" => .obowiazujacy
  | "DU/2015/1926" => .obowiazujacy
  | "DU/2015/277" => .obowiazujacy
  | "DU/2015/434" => .uchylony
  | "DU/2015/881" => .obowiazujacy
  | "DU/2016/1131" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/1954" => .obowiazujacy
  | "DU/2016/1991" => .obowiazujacy
  | "DU/2016/2145" => .uchylony
  | "DU/2016/281" => .uchylony
  | "DU/2016/566" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/202" => .obowiazujacy
  | "DU/2017/32" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/785" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1991"⟩, ⟨0, "DU/2017/60"⟩, ⟨0, "DU/2017/202"⟩, ⟨0, "DU/2017/1089"⟩, ⟨0, "DU/2011/981"⟩, ⟨46, "DU/2017/32"⟩, ⟨46, "DU/2017/60"⟩, ⟨46, "DU/2017/785"⟩, ⟨46, "DU/1991/131"⟩, ⟨49, "DU/2015/881"⟩, ⟨49, "DU/2016/1954"⟩, ⟨49, "DU/2017/32"⟩, ⟨49, "DU/2017/785"⟩, ⟨49, "DU/1995/243"⟩, ⟨54, "DU/2015/277"⟩, ⟨54, "DU/2015/1926"⟩, ⟨54, "DU/2007/493"⟩, ⟨61, "DU/2016/1948"⟩, ⟨61, "DU/2017/32"⟩, ⟨61, "DU/2017/60"⟩, ⟨61, "DU/2017/785"⟩, ⟨61, "DU/2011/1368"⟩, ⟨62, "DU/2012/1068"⟩, ⟨62, "DU/2015/1320"⟩, ⟨62, "DU/2017/60"⟩, ⟨65, "DU/2014/1133"⟩, ⟨65, "DU/2016/566"⟩, ⟨65, "DU/2016/1991"⟩, ⟨71, "DU/2014/1133"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1131"⟩, ⟨46, "DU/2016/2145"⟩, ⟨49, "DU/2015/434"⟩, ⟨54, "DU/2014/1789"⟩, ⟨61, "DU/2016/281"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1215
