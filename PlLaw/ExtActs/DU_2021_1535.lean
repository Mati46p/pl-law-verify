import PlLaw.Ext

/-! DU/2021/1535: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1535
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/24" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/804" => .uchylony
  | "DU/2003/873" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2013/1160" => .obowiazujacy
  | "DU/2015/1925" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1909" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/1771" => .uchylony
  | "DU/2019/2195" => .uchylony
  | "DU/2020/1057" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1219" => .uchylony
  | "DU/2020/1423" => .obowiazujacy
  | "DU/2020/1842" => .uchylony
  | "DU/2020/2080" => .uchylony
  | "DU/2020/2400" => .uchylony
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/842" => .uchylony
  | "DU/2021/1038" => .obowiazujacy
  | "DU/2021/1072" => .uchylony
  | "DU/2021/1080" => .obowiazujacy
  | "DU/2021/1082" => .uchylony
  | "DU/2021/11" => .obowiazujacy
  | "DU/2021/1132" => .uchylony
  | "DU/2021/1163" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/1192" => .obowiazujacy
  | "DU/2021/1221" => .uchylony
  | "DU/2021/1236" => .obowiazujacy
  | "DU/2021/1243" => .obowiazujacy
  | "DU/2021/1284" => .uchylony
  | "DU/2021/1505" => .obowiazujacy
  | "DU/2021/1516" => .uchylony
  | "DU/2021/178" => .uchylony
  | "DU/2021/266" => .uchylony
  | "DU/2021/305" => .uchylony
  | "DU/2021/328" => .uchylony
  | "DU/2021/355" => .obowiazujacy
  | "DU/2021/425" => .uchylony
  | "DU/2021/442" => .uchylony
  | "DU/2021/680" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/1236"⟩, ⟨0, "DU/2009/1240"⟩, ⟨39, "DU/1991/24"⟩, ⟨42, "DU/2021/11"⟩, ⟨42, "DU/2021/1177"⟩, ⟨42, "DU/2021/1243"⟩, ⟨42, "DU/1995/654"⟩, ⟨46, "DU/2021/1192"⟩, ⟨46, "DU/1996/492"⟩, ⟨57, "DU/1996/561"⟩, ⟨60, "DU/1997/484"⟩, ⟨61, "DU/2001/627"⟩, ⟨65, "DU/2021/1038"⟩, ⟨65, "DU/2021/1243"⟩, ⟨65, "DU/2003/873"⟩, ⟨66, "DU/2020/2398"⟩, ⟨66, "DU/2013/1160"⟩, ⟨67, "DU/2015/1925"⟩, ⟨68, "DU/2021/680"⟩, ⟨68, "DU/2021/1177"⟩, ⟨68, "DU/2016/996"⟩, ⟨78, "DU/2017/1909"⟩, ⟨81, "DU/2021/1163"⟩, ⟨81, "DU/2018/723"⟩, ⟨87, "DU/2020/374"⟩, ⟨93, "DU/2020/568"⟩, ⟨99, "DU/2021/1080"⟩, ⟨99, "DU/2020/1086"⟩, ⟨103, "DU/2020/1423"⟩, ⟨121, "DU/2021/355"⟩, ⟨121, "DU/2021/680"⟩, ⟨121, "DU/2021/1505"⟩, ⟨121, "DU/2005/1538"⟩, ⟨161, "DU/2017/59"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/305"⟩, ⟨39, "DU/2021/266"⟩, ⟨42, "DU/2019/2195"⟩, ⟨46, "DU/2021/178"⟩, ⟨57, "DU/2021/425"⟩, ⟨60, "DU/2021/442"⟩, ⟨61, "DU/2020/1219"⟩, ⟨62, "DU/2021/1221"⟩, ⟨62, "DU/2001/804"⟩, ⟨65, "DU/2020/1057"⟩, ⟨66, "DU/2019/1771"⟩, ⟨67, "DU/2021/1516"⟩, ⟨68, "DU/2020/842"⟩, ⟨78, "DU/2021/1284"⟩, ⟨81, "DU/2021/1132"⟩, ⟨87, "DU/2020/1842"⟩, ⟨99, "DU/2021/1072"⟩, ⟨106, "DU/2020/2400"⟩, ⟨121, "DU/2021/328"⟩, ⟨121, "DU/2020/2080"⟩, ⟨161, "DU/2021/1082"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1535
