import PlLaw.Ext

/-! DU/2019/860: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_860
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/59" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/2000/1118" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2008/1414" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2012/161" => .obowiazujacy
  | "DU/2014/1741" => .obowiazujacy
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2016/10" => .uchylony
  | "DU/2017/682" => .uchylony
  | "DU/2018/1025" => .uchylony
  | "DU/2018/1104" => .obowiazujacy
  | "DU/2018/1218" => .uchylony
  | "DU/2018/1382" => .uchylony
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1829" => .uchylony
  | "DU/2018/2073" => .obowiazujacy
  | "DU/2018/2141" => .uchylony
  | "DU/2018/2224" => .uchylony
  | "DU/2018/2244" => .obowiazujacy
  | "DU/2018/609" => .uchylony
  | "DU/2018/950" => .obowiazujacy
  | "DU/2019/303" => .obowiazujacy
  | "DU/2019/540" => .uchylony
  | "DU/2019/60" => .obowiazujacy
  | "DU/2019/684" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2018/950"⟩, ⟨6, "DU/2019/303"⟩, ⟨6, "DU/2018/1104"⟩, ⟨6, "DU/2018/1629"⟩, ⟨6, "DU/2018/2073"⟩, ⟨6, "DU/2018/2244"⟩, ⟨6, "DU/2019/80"⟩, ⟨6, "DU/2019/730"⟩, ⟨6, "DU/2018/1544"⟩, ⟨6, "DU/2019/60"⟩, ⟨6, "DU/2018/1669"⟩, ⟨6, "DU/1964/59"⟩, ⟨6, "DU/1964/93"⟩, ⟨6, "DU/1991/91"⟩, ⟨6, "DU/2000/580"⟩, ⟨6, "DU/2000/1118"⟩, ⟨6, "DU/2008/1414"⟩, ⟨6, "DU/2012/161"⟩, ⟨6, "DU/2010/1427"⟩, ⟨6, "DU/2011/112"⟩, ⟨6, "DU/2014/1741"⟩, ⟨86, "DU/2019/60"⟩, ⟨86, "DU/2015/1274"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/2017/682"⟩, ⟨6, "DU/2018/1025"⟩, ⟨6, "DU/2019/540"⟩, ⟨6, "DU/2018/1218"⟩, ⟨6, "DU/2018/609"⟩, ⟨6, "DU/2016/10"⟩, ⟨6, "DU/2018/1829"⟩, ⟨6, "DU/2018/1382"⟩, ⟨6, "DU/2019/684"⟩, ⟨6, "DU/2018/2224"⟩, ⟨86, "DU/2018/2141"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_860
