import PlLaw.Ext

/-! DU/2019/492: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_492
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/792" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/781" => .obowiazujacy
  | "DU/2017/1393" => .uchylony
  | "DU/2017/1857" => .uchylony
  | "DU/2017/2077" => .uchylony
  | "DU/2017/2192" => .uchylony
  | "DU/2017/827" => .uchylony
  | "DU/2018/1182" => .uchylony
  | "DU/2018/1252" => .uchylony
  | "DU/2018/1311" => .uchylony
  | "DU/2018/1496" => .uchylony
  | "DU/2018/1543" => .uchylony
  | "DU/2018/1693" => .obowiazujacy
  | "DU/2018/1808" => .uchylony
  | "DU/2018/2170" => .uchylony
  | "DU/2018/2190" => .uchylony
  | "DU/2018/2204" => .uchylony
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/2219" => .obowiazujacy
  | "DU/2018/2308" => .uchylony
  | "DU/2018/2348" => .obowiazujacy
  | "DU/2018/755" => .uchylony
  | "DU/2018/800" => .uchylony
  | "DU/2019/270" => .obowiazujacy
  | "DU/2019/371" => .obowiazujacy
  | "DU/2019/426" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/2259"⟩, ⟨74, "DU/1995/792"⟩, ⟨75, "DU/1996/561"⟩, ⟨80, "DU/2016/2259"⟩, ⟨81, "DU/2016/2259"⟩, ⟨88, "DU/2018/1693"⟩, ⟨88, "DU/1997/43"⟩, ⟨94, "DU/1997/348"⟩, ⟨95, "DU/1997/484"⟩, ⟨96, "DU/2019/371"⟩, ⟨96, "DU/1997/679"⟩, ⟨101, "DU/2018/2348"⟩, ⟨101, "DU/2019/270"⟩, ⟨101, "DU/1997/741"⟩, ⟨107, "DU/1997/926"⟩, ⟨108, "DU/2018/2215"⟩, ⟨108, "DU/2000/306"⟩, ⟨109, "DU/2000/948"⟩, ⟨117, "DU/2003/594"⟩, ⟨118, "DU/2018/2219"⟩, ⟨118, "DU/2011/654"⟩, ⟨119, "DU/2015/1322"⟩, ⟨124, "DU/2015/1272"⟩, ⟨133, "DU/2016/781"⟩, ⟨155, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1182"⟩, ⟨74, "DU/2019/426"⟩, ⟨75, "DU/2018/2170"⟩, ⟨88, "DU/2017/827"⟩, ⟨88, "DU/2018/1496"⟩, ⟨94, "DU/2018/755"⟩, ⟨95, "DU/2018/1808"⟩, ⟨96, "DU/2017/1393"⟩, ⟨101, "DU/2018/2204"⟩, ⟨107, "DU/2018/800"⟩, ⟨108, "DU/2018/1252"⟩, ⟨109, "DU/2018/1311"⟩, ⟨117, "DU/2018/1543"⟩, ⟨118, "DU/2018/2190"⟩, ⟨119, "DU/2018/2308"⟩, ⟨124, "DU/2017/1857"⟩, ⟨133, "DU/2017/2192"⟩, ⟨155, "DU/2017/2077"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_492
