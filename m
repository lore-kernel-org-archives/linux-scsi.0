Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972381;
	b=Q+5m6bsTifp5ouDVKnaWa6h1C5RsqTRQXIbNRAxErmNLB8V5Mwyu9gz7pCVv3IYPOhpL
	 krL7mMH9Iy06DIY4wdhCgqlIHY8Rua11Bd9ftc2ObN3OrD2fbNPTv+M/WwVwlPhzIuNGA
	 GI/gfNWxNW1IfXUzZR5NRoA+wxewOpnhuT6vFvPzD2BG6IFblUD4ns6KBL3P9CzCogfo5
	 0TzNnkslrksw2Q3BC3zjexfSvs/28cgEIsxXcYeMLT/6V1DC/fPnwVSJIVQKXK3NAOEiU
	 J8krPjOIEEIJjaMK8CHEiLzc26Z53neBUHYwmAs39gKeSwSW0YpT4nqPiyKUXVJoYxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YlfUVpA57LM9FdPrkLQTKcpYysKd6RhJ1TkyZSMjHsE=;
	b=H8e/1RVkZQg4ebTHosW5I8haQ17SpFzsmqyx132FNOIv2tEKtrGCMbjaKZ0NwSnRYy1D
	 4JZ7KxWnl/d/11xsyGUcjTsLfqjmc08KQP24qOM96fXgiPSVYm3nYU0qzZmvmm9CqZr8g
	 BNnQc00leDC7mzj3yL0cKplOCx/CoK04MvvmI8dqEZZE3Me1DXxFhbpX+FkPo4MEUaInW
	 o5ySxk/kSwie0hah5VsvVbgdxtlnBnL5g5ofdAJjnJcrEv83uFE27kAeXRDN7O/awUSuB
	 PfYVKv3jax3iemJsEJl+7X3rGYM0Js9uz2w0kL/0wS15GQUwPkJwcPmFGOgvsdqHyjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CS+Pro9L;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CA2606A338
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 20:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0CA2606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CS+Pro9L
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b546061d58so2565067c88.1
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 12:46:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797972380; x=1798577180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YlfUVpA57LM9FdPrkLQTKcpYysKd6RhJ1TkyZSMjHsE=;
        b=CS+Pro9L4dGX5zAz98g9K4Tq8IBhogs/qdQJW98U5VB7cXEiKy2v9JzAKdWZowXA/A
         eXvTBgzYPE90D06xEjXTlXmrdozplMlWUFD+vm9Led2m1x/+zUho+Oe+e1c4oRnNjgDF
         NtDlg452aHW8xcn2oP5/PNSL4zx36PDksg8uvs6EuTOMQzDcwliajLDpuRsj1dvAqLrM
         jt/G6JDnNj3a526GjDqoij/94twui8FNDQloFYKG0QN7jnJLTMOIvQk8pI8h5geZbilw
         bmyHY2lzXkruM/4AxXpr0CrZyy91GgWvXK1udfliuAcXhY1GDNrEFw1GI1habuHGbO3v
         y9jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972380; x=1798577180;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YlfUVpA57LM9FdPrkLQTKcpYysKd6RhJ1TkyZSMjHsE=;
        b=pbfgpKjTBGEN7tWfUrwOYtFbp8Yk7DsLx0b6YmhKvqe8xiKlI9kIGGa8Hv1Jem/aA5
         i0piEFwXT6Quu7TMAhZpu8OggCf3jgx58ORpZ0U9f1UOqg6w4YrWs9Gnq40fyPVjx99I
         bg94iSTg5/UO5oCEb6cHyIfGF+/ube2VN5zB9q51VQCZ/oSLjaTeRbqhdtZBTUcCp36w
         7l8OB9KXscEqe5hzZ1+HMOs8JJdS12HtSdfLh+gQGlFmiFAu0PBQe16w9x1EZneRNfNO
         HZAjatNau7p0ul+qsaZXobWVvHOGBfkJc3g+yCplDRe3bO7fobCnUHWfeCkmVPHt9PH7
         lWvA==
X-Forwarded-Encrypted: i=1; AL+hErEzPMzOeyXZDKEEHgFwnEU8rQ4eDHlyrUsa3PLf1AWy9m0zI3zmcEBA941n7BrvsuZfxhwM6jcgiNAq@vger.kernel.org
X-Gm-Message-State: AB4q+uH1pD9Icpe07lKf2eEXWi/i+5p6mghP9bZ33C5vrBAd/TBP23Is
	dRJBN50y9sAcrbXn6X+oUt7dDZUjK4GB32i9qDMWUg9UAff7PzekA6ww
X-Gm-Gg: AZFdTZf6S91lyxpBfxoACBpRGGEcbfxnB6E0ZekvGelaWqU4e11XgirpFBDjkdsNQsD
	FJbVCRVtbtSDgu67Ej6JSLWl80OkcM/J6wepNNmQvJTdX0/uGhKwSaWVa6ynnx+o74KWBPwU7NT
	2Vf9c7mdMMstDIgtWPA6yPEzU+H0XoLTd6E+KX+tOZ5rA27MxPqL4m8JfMFGs3cIeeVhUUrh+T/
	7Oce4iepYA0uplmsxon9EGGeWs2bd17o91KUPmlmgkenX6LL51qclXKT2OwxJtCGYY+pIxIhr6L
	CQeEZtrjm+4ZuyxIXhR+H5iFpubM9PsWtosmkVl2V2c6cLW3vI+qAK1x2inhGCijEn5E6J+aYAQ
	MT0oNDX/pAEpIuTVeznk+n/QvH3vgqu3A9/7YmsAdASeOBuLX93YeRcBXgfoz/RFaYix913LXJW
	798Y19Y3HUFs4xbPMphGEKcs/8nwFz42foviD7cFTjujIf2H9dW5w1nsgsrBIRwv+x9MHkRHJI3
	ZJXwj1h5SfRkQQpBJkD8bQSFdWPx3JB1DYRNCNWCCs2+gpZLMpvzmWcRe6vhf9ncJK7TWo7RHdF
	IozkrTbl0A7J9vlQ5Hud50uveO5Clcthe86QPn08EnJjT7VDiQgwUbyicargwaPRPeJ/dFjvuyD
	uaodAx1CPqgian6EplA==
X-Received: by 2002:a05:701a:cc8b:20b0:1b6:2db5:7882 with SMTP id a92af1059eb24-1c9b74152abmr2993358c88.9.1797972379886;
        Tue, 22 Dec 2026 12:46:19 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm34481490c88.15.2026.12.22.12.46.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:46:19 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH 3/3] scsi: target: core: Do not take a pr_kref on a dying se_dev_entry
Date: Tue, 22 Dec 2026 17:45:08 -0300
Message-ID: <3a1da98d-cdc2-42c0-a5b5-e687f28a0a06@gmail.com>
In-Reply-To: <587aaf39-8803-4dd9-b42d-a132f4a2fae5@gmail.com>
References: <587aaf39-8803-4dd9-b42d-a132f4a2fae5@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

core_get_se_deve_from_rtpi() walks nacl->lun_entry_hlist under RCU and
takes a reference with kref_get(&deve->pr_kref) on the matching entry.
core_disable_device_list_for_node() unlinks an entry with
hlist_del_rcu(), drops the initial pr_kref, waits for pr_comp and frees
the entry with call_rcu(). A reader that found the entry before it was
unlinked can therefore call kref_get() after the count has reached zero
and pr_comp has completed. The removal then does not wait for the
reader, and the entry is freed after the RCU grace period while the
REGISTER AND MOVE or SPEC_I_PT command that looked it up still uses it.
The dynamic to explicit mapped LUN conversion in
core_enable_device_list_for_node() retires the old entry the same way.

__core_scsi3_do_alloc_registration() and
__core_scsi3_check_aptpl_registration() take the reference on an entry
returned by target_nacl_find_deve() under RCU in the same way.

Use kref_get_unless_zero() in all three places and treat an entry whose
pr_kref is already zero as not found. The ALL_TG_PT lookup in
__core_scsi3_alloc_registration() is not affected: it takes the
reference under lun_deve_lock while the entry is still on
lun->lun_deve_list, and the removal paths take it off that list before
dropping the initial reference.

Found by code inspection. With an mdelay() added between the lookup and
the reference and the mapped LUN removed during the delay, a SPEC_I_PT
REGISTER naming that initiator triggers "refcount_t: addition on 0;
use-after-free." in core_get_se_deve_from_rtpi(), followed by an
underflow when the command drops the reference. A stress loop without
the delay did not hit the window.

Fixes: 29a05deebf6c ("target: Convert se_node_acl->device_list[] to RCU hlist")
Fixes: 3ccd6e83df8a ("target: Fix PR registration + APTPL RCU conversion regression")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_device.c | 8 ++++++--
 drivers/target/target_core_pr.c     | 9 +++++----
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/target/target_core_device.c b/drivers/target/target_core_device.c
index c5d5d6a91f..97e6084bc1 100644
--- a/drivers/target/target_core_device.c
+++ b/drivers/target/target_core_device.c
@@ -219,8 +219,12 @@ struct se_dev_entry *core_get_se_deve_from_rtpi(
 		}
 		if (lun->lun_tpg->tpg_rtpi != rtpi)
 			continue;
-
-		kref_get(&deve->pr_kref);
+		/*
+		 * A zero pr_kref means core_disable_device_list_for_node()
+		 * has already unlinked the entry and is about to free it.
+		 */
+		if (!kref_get_unless_zero(&deve->pr_kref))
+			continue;
 		rcu_read_unlock();
 
 		return deve;
diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 74b201511c..059ba8a452 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -691,14 +691,14 @@ static struct t10_pr_registration *__core_scsi3_do_alloc_registration(
 	} else {
 		rcu_read_lock();
 		pr_reg->pr_reg_deve = target_nacl_find_deve(nacl, mapped_lun);
-		if (!pr_reg->pr_reg_deve) {
+		if (!pr_reg->pr_reg_deve ||
+		    !kref_get_unless_zero(&pr_reg->pr_reg_deve->pr_kref)) {
 			rcu_read_unlock();
 			pr_err("Unable to locate PR deve %s mapped_lun: %llu\n",
 				nacl->initiatorname, mapped_lun);
 			kmem_cache_free(t10_pr_reg_cache, pr_reg);
 			return NULL;
 		}
-		kref_get(&pr_reg->pr_reg_deve->pr_kref);
 		rcu_read_unlock();
 	}
 	pr_reg->pr_res_mapped_lun = mapped_lun;
@@ -997,13 +997,14 @@ static int __core_scsi3_check_aptpl_registration(
 			 */
 			rcu_read_lock();
 			pr_reg->pr_reg_deve = target_nacl_find_deve(nacl, mapped_lun);
-			if (!pr_reg->pr_reg_deve) {
+			if (!pr_reg->pr_reg_deve ||
+			    !kref_get_unless_zero(&pr_reg->pr_reg_deve->pr_kref)) {
 				pr_err("Unable to locate PR APTPL %s mapped_lun:"
 					" %llu\n", nacl->initiatorname, mapped_lun);
+				pr_reg->pr_reg_deve = NULL;
 				rcu_read_unlock();
 				continue;
 			}
-			kref_get(&pr_reg->pr_reg_deve->pr_kref);
 			rcu_read_unlock();
 
 			pr_reg->pr_reg_nacl = nacl;
-- 
2.55.0

