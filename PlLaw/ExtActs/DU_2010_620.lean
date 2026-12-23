import PlLaw.Ext

/-! DU/2010/620: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_620
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/408" => .uchylony
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1996/777" => .obowiazujacy
  | "DU/1997/469" => .uchylony
  | "DU/1997/681" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2002/1682" => .obowiazujacy
  | "DU/2003/1175" => .uchylony
  | "DU/2003/595" => .uchylony
  | "DU/2004/2390" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2007/1242" => .obowiazujacy
  | "DU/2007/789" => .uchylony
  | "DU/2008/730" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2010/615" => .uchylony
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/617" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2010/616"⟩, ⟨2, "DU/2010/617"⟩, ⟨3, "DU/2010/618"⟩, ⟨4, "DU/2010/619"⟩, ⟨11, "DU/1984/268"⟩, ⟨14, "DU/2010/619"⟩, ⟨16, "DU/1990/179"⟩, ⟨17, "DU/1991/31"⟩, ⟨20, "DU/2010/619"⟩, ⟨27, "DU/1991/444"⟩, ⟨30, "DU/1991/464"⟩, ⟨33, "DU/1992/86"⟩, ⟨36, "DU/1996/777"⟩, ⟨37, "DU/1997/769"⟩, ⟨41, "DU/1997/681"⟩, ⟨42, "DU/2000/306"⟩, ⟨43, "DU/2000/1158"⟩, ⟨47, "DU/2002/1682"⟩, ⟨63, "DU/2006/1592"⟩, ⟨67, "DU/2007/1242"⟩, ⟨71, "DU/2007/1242"⟩, ⟨74, "DU/2008/730"⟩, ⟨84, "DU/2009/417"⟩, ⟨85, "DU/2009/1240"⟩, ⟨86, "DU/2009/1241"⟩, ⟨108, "DU/2010/616"⟩, ⟨109, "DU/2010/616"⟩, ⟨111, "DU/2010/616"⟩, ⟨114, "DU/2010/616"⟩, ⟨115, "DU/2010/616"⟩, ⟨115, "DU/1974/141"⟩, ⟨116, "DU/2010/616"⟩, ⟨118, "DU/2010/616"⟩, ⟨119, "DU/2010/616"⟩, ⟨120, "DU/2010/616"⟩, ⟨121, "DU/2010/616"⟩, ⟨123, "DU/2010/617"⟩, ⟨124, "DU/2010/617"⟩, ⟨127, "DU/2010/617"⟩, ⟨128, "DU/2010/617"⟩, ⟨132, "DU/2010/617"⟩, ⟨133, "DU/2010/617"⟩, ⟨134, "DU/2010/617"⟩, ⟨135, "DU/2010/617"⟩, ⟨137, "DU/2010/617"⟩, ⟨140, "DU/2010/618"⟩, ⟨141, "DU/2010/618"⟩, ⟨142, "DU/2010/618"⟩, ⟨145, "DU/2010/618"⟩, ⟨147, "DU/2010/618"⟩, ⟨148, "DU/2010/618"⟩, ⟨150, "DU/2010/618"⟩, ⟨152, "DU/2010/618"⟩, ⟨153, "DU/2010/618"⟩, ⟨154, "DU/2010/618"⟩, ⟨155, "DU/2010/618"⟩, ⟨156, "DU/2010/618"⟩, ⟨157, "DU/2010/618"⟩, ⟨158, "DU/2010/618"⟩, ⟨159, "DU/2010/618"⟩, ⟨162, "DU/2008/730"⟩, ⟨164, "DU/2010/618"⟩, ⟨169, "DU/2010/619"⟩, ⟨179, "DU/2010/619"⟩, ⟨180, "DU/2010/619"⟩, ⟨182, "DU/2010/619"⟩, ⟨183, "DU/2010/619"⟩, ⟨186, "DU/2010/619"⟩, ⟨187, "DU/2010/619"⟩, ⟨188, "DU/2010/619"⟩, ⟨194, "DU/2010/619"⟩, ⟨195, "DU/2010/619"⟩, ⟨198, "DU/2010/619"⟩, ⟨200, "DU/2010/619"⟩, ⟨202, "DU/2010/619"⟩, ⟨203, "DU/2010/619"⟩, ⟨207, "DU/2010/619"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2010/615"⟩, ⟨7, "DU/2004/2390"⟩, ⟨8, "DU/2007/789"⟩, ⟨9, "DU/1985/170"⟩, ⟨10, "DU/1997/469"⟩, ⟨22, "DU/1991/408"⟩, ⟨44, "DU/2001/1229"⟩, ⟨50, "DU/2003/595"⟩, ⟨53, "DU/2003/1175"⟩, ⟨58, "DU/2005/1365"⟩, ⟨66, "DU/2007/789"⟩, ⟨70, "DU/2007/789"⟩, ⟨88, "DU/2004/2390"⟩, ⟨88, "DU/2010/615"⟩, ⟨89, "DU/2010/615"⟩, ⟨94, "DU/2010/615"⟩, ⟨96, "DU/2010/615"⟩, ⟨97, "DU/2004/2390"⟩, ⟨97, "DU/2010/615"⟩, ⟨99, "DU/2010/615"⟩, ⟨100, "DU/2010/615"⟩, ⟨101, "DU/2010/615"⟩, ⟨102, "DU/2010/615"⟩, ⟨103, "DU/2010/615"⟩, ⟨105, "DU/2010/615"⟩, ⟨128, "DU/2004/2390"⟩, ⟨140, "DU/1985/170"⟩, ⟨141, "DU/2004/2390"⟩, ⟨142, "DU/2004/2390"⟩, ⟨143, "DU/1985/170"⟩, ⟨147, "DU/2004/2390"⟩, ⟨148, "DU/2004/2390"⟩, ⟨149, "DU/2004/2390"⟩, ⟨165, "DU/1997/469"⟩, ⟨185, "DU/1997/469"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_620
