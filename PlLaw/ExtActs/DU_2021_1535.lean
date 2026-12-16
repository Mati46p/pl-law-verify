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
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1423" => .obowiazujacy
  | "DU/2020/2400" => .uchylony
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/1240"⟩, ⟨50, "DU/1991/24"⟩, ⟨53, "DU/1995/654"⟩, ⟨57, "DU/1996/492"⟩, ⟨68, "DU/1996/561"⟩, ⟨71, "DU/1997/484"⟩, ⟨72, "DU/2001/627"⟩, ⟨76, "DU/2003/873"⟩, ⟨77, "DU/2013/1160"⟩, ⟨78, "DU/2015/1925"⟩, ⟨79, "DU/2016/996"⟩, ⟨81, "DU/2009/1240"⟩, ⟨89, "DU/2017/1909"⟩, ⟨92, "DU/2018/723"⟩, ⟨98, "DU/2020/374"⟩, ⟨106, "DU/2020/568"⟩, ⟨110, "DU/2019/2019"⟩, ⟨112, "DU/2020/1086"⟩, ⟨116, "DU/2020/1423"⟩, ⟨136, "DU/2005/1538"⟩, ⟨176, "DU/2017/59"⟩, ⟨195, "DU/1991/24"⟩, ⟨195, "DU/1996/561"⟩, ⟨195, "DU/2001/627"⟩, ⟨195, "DU/2013/1160"⟩, ⟨195, "DU/2016/996"⟩, ⟨195, "DU/2018/723"⟩, ⟨195, "DU/2020/568"⟩, ⟨195, "DU/2020/1086"⟩, ⟨195, "DU/2020/1423"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨73, "DU/2001/804"⟩, ⟨119, "DU/2020/2400"⟩, ⟨144, "DU/2020/2400"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1535
