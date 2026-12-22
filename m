Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969561;
	b=BVqQpv2ZsWSu3ukND+3d4rrS2JFJEWAP2Uuz0ZSw8Qckq026tp78OCmkC6itlTdXkJZQ
	 BoWJdfkY1QGWb9bq3n9ruT100b4tHZ2CAr7uRlci8sm/7BFMKoQVDGoPPEUveQjDM6ILX
	 rAhBL6m4ppstrXa0m1TiyLL8UGQ0iWXne9atcwE9WWcpwG2s+cgO/3VdLQC2hdalgtMR/
	 M0P2ih2TKqNuM/G3woxpGnAzzCdD6lYB8J8i/0sxiUWP374PUFQUlCFtd7ELS5wUmDUjL
	 39/cTXnIcFSJgjPY8ACU9NnQhOdxT0VREZOQ3BXLdh1z5RFjbzYCoDKsBxMXEJrNXeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FF/7WIkALA21BAjTKy5nIGyUDvao2VciyWZwi9XBDc4=;
	b=cdp5+UY81aZfbETAg23TCJi+5AECccfJ3cJjtXuNuiyLApJVguIifiXCo2Xq85u5I3/4
	 tKD36dvdMOUhA2vocSAkhwFhmGoM4zHu/ucW8Qoed970TgK1EIinc+VlfdC+gj9xHmNpp
	 NB+MIs5XrNpajTq0hn4a34uXAwiibGXisxct+BDTxnyPKcYCNzFgB94KaL4/UlR3RPfJ4
	 EqHgRYHa65Kxz4M3sjM3NZwXZcsFRCANTsmFDLB1A1G2PGVpRdhaurTkgOQzOQ/biNYja
	 0RKAPPlDJrkFdfcmaqQVUnx0F90AtENqUoyl4fUdJM4FPs5LcrAngUSQy7i3Y7fVzhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyuYLb51;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E44606A338
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 19:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09E44606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyuYLb51
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so701355a91.1
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 11:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969560; x=1798574360; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FF/7WIkALA21BAjTKy5nIGyUDvao2VciyWZwi9XBDc4=;
        b=hyuYLb51YIH0CLMiRlZLDIyS0WPY3gFaaOp9xzWocWriUCOxQ1UL9+0e1DoBoVAn7z
         Q2HMa+VeRwrx+q6HIq+8k01mrZHGKy331IMM5xVY9V9JQWw4TSyQvAJO++iu0B4V5uSr
         b4847eNzPdkM2SdbNhIL7RbVX7Aq+BFMU7XAj/T7g2Mk3FYD2aqfFSrJc/lJgLqFWRrI
         0JB/gEXlvDA35v5Yq15Qeq10MW2+GxT6g/gy3IgYDZlZVGLykULsw27A7IIhB1gLJPZh
         dJ0t2ibvFaUolZQUazVvBxg2vywy2m+MfSDUhEaaFJVy8q9LNNRofb5OUugGXvtbDrt7
         QO1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969560; x=1798574360;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FF/7WIkALA21BAjTKy5nIGyUDvao2VciyWZwi9XBDc4=;
        b=UVlCIAcZufdrJd+uiRhzScqxwjA8AMWXXan34mMnXFdD/ATtm2jBLqb3y/0AJzxKmH
         g6C4ccXghJfMB+iJldoaOqftB73wBpZBRBzS8JqVz+AnWkh2zB97vMQHZSXCWIkAY5r9
         lx5bnCYDdHzS4/7/OKDkZpcDe6aYfsLdVHqPFMaJQEXlM0PwqqdBzpItIwAjcZHwhzMM
         iOuTy5ipNs6vC64aSqyluIgiPCNv5VITuguiIrL5uJj2ZQT14jTzceY6aweEc6Q1BCc1
         ljVwd9y5ANtvtCIMxHcs+IG0xSO6E33PMeQsEW206SInO4rZdiLY+e/xLGNib/JWPyl3
         B/4Q==
X-Forwarded-Encrypted: i=1; AL+hErGN+6VVAm74ggH4zPgjCOhNj9z+wUd3WYFSQN8b3mZRXUjarrmRsviqw84s7mi/lso3FPn4HqYGiEsX@vger.kernel.org
X-Gm-Message-State: AB4q+uGUwCzDmNNJBTnyANolXzfFYCaECZo0lLAVZXt4QVurH5OGlF6N
	Q+pNimQNbZDCyDwBK645fAHleIDjIePqCd7VdPfe4JY9qV2SIuWi9ZdlQcs1SvrK8fqFNg==
X-Gm-Gg: AZFdTZcQeEH8oY6kxHL+l/7mP9REsQAK5T6Pohps1qlcAWaf5Fog1DmYrV1+BdaLxFx
	Gsn6srHk7C8T8hmzPEfHxm7k4/1cM4s7n1XMCnU6sGA0GCWKY+1hdC5IrwIRH22HzCjNeWijzsc
	+XHgLQUq2uFe1s23kUlz1SE9mzCIMUubbCXn+qkRuCRgNigFAIFFhMTDQWlVaU3lgP2BTLN9sX/
	h2xSs4OpjpJS1ZbKxII+Cfp0QRU/xjFEzvMlebCxmDHC7ohSv2JqpfbwKqBtrZvm/YhD0MN50Y3
	/Ze6v8ntaQwe6POXuEYbxnxOQWf/0uE+CMcbd0sXLt3Ooy5N0jorDxSnw/Rg6cQf2FtX0rAr3uN
	p7ZXEPuPDL6L4ibzvHofYc4TxNPZWPdvPUF0uz6M/Tco47gKKP1nIbQx9LadNq5oqCQ5Ts59b8n
	loprMGnkVmAd+USc2LRi6/FVRYkh3+mQg5QnmkCvwJVa5oCMMMo+IzRT0DDCi79Z1rjBfPRp5Dn
	xXBkDKFrdNsfgC7fNkZPv/mVFArHooSueFnDx1eprTswUAS2QnWqUyXOT6EadXXCg+KBaCLhC24
	Q0A4casKtcSIteG6mimCBdHUS6mduMER3XooWuG2C3r8W6tGFumgsE7+pW3tdyyMcHpe0p3hdqx
	k0ZtieXkK8NR/Bc6cVg==
X-Received: by 2002:a17:90b:5748:b0:3b9:9380:7b81 with SMTP id 98e67ed59e1d1-3bbbb48d65bmr2986968a91.10.1797969560187;
        Tue, 22 Dec 2026 11:59:20 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f76b81967dsm26589315ad.3.2026.12.22.11.59.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:59:19 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] scsi: target: core: Fix pr_kref double put in REGISTER AND MOVE
Date: Tue, 22 Dec 2026 16:58:37 -0300
Message-ID: <88d5e94c-4704-4d32-ad5e-08f354102e03@gmail.com>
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

core_scsi3_emulate_pro_register_and_move() looks up the destination
se_dev_entry with core_get_se_deve_from_rtpi(), which takes a pr_kref
reference, and releases it at the end with
core_scsi3_lunacl_undepend_item(), which drops the configfs dependency
and that reference.

If the destination I_T nexus is not registered yet, dest_se_deve is
passed to core_scsi3_alloc_registration().
__core_scsi3_do_alloc_registration() takes no reference of its own for
a caller-supplied se_dev_entry, but __core_scsi3_add_registration()
drops one once the registration is added. The reference from
core_get_se_deve_from_rtpi() is then dropped a second time by the final
core_scsi3_lunacl_undepend_item(). This puts the se_dev_entry's initial
reference, so pr_kref reaches zero and pr_comp is completed while the
LUN is still mapped.
core_disable_device_list_for_node() then no longer waits for PR users of
the se_dev_entry before freeing it, and the next PR command that takes
a reference on it triggers refcount_t warnings:

  refcount_t: addition on 0; use-after-free.
  refcount_t: underflow; use-after-free.
  refcount_t: saturated; leaking memory.

Take a reference for __core_scsi3_add_registration() before allocating
the registration, and drop it if the allocation fails. The reference
from core_get_se_deve_from_rtpi() is then released only by the final
core_scsi3_lunacl_undepend_item(), as when the destination is already
registered.

Reproduced on an iSCSI ramdisk LUN: initiator A registers and takes a
Write Exclusive reservation, then moves it with REGISTER AND MOVE to an
unregistered I_T nexus of initiator B. The next REGISTER through B's
mapping logs the warnings above. With this patch pr_kref of B's
se_dev_entry is back to its initial value after the move, no warnings
are logged, and the mapping can be deleted and the modules unloaded.
Moving to an already registered I_T nexus and a failed registration
allocation leave pr_kref balanced before and after.

Fixes: 3ccd6e83df8a ("target: Fix PR registration + APTPL RCU conversion regression")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a328766..f7cd5dee57 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -3498,9 +3498,17 @@ core_scsi3_emulate_pro_register_and_move(struct se_cmd *cmd, u64 res_key,
 		struct se_lun *dest_lun = dest_se_deve->se_lun;
 
 		spin_unlock(&dev->dev_reservation_lock);
+		/*
+		 * __core_scsi3_add_registration() drops a dest_se_deve->pr_kref
+		 * reference once the registration is added. Take one for it, so
+		 * the reference from core_get_se_deve_from_rtpi() is still held
+		 * for core_scsi3_lunacl_undepend_item() below.
+		 */
+		kref_get(&dest_se_deve->pr_kref);
 		if (core_scsi3_alloc_registration(cmd->se_dev, dest_node_acl,
 					dest_lun, dest_se_deve, dest_se_deve->mapped_lun,
 					iport_ptr, sa_res_key, 0, aptpl, 2, 1)) {
+			kref_put(&dest_se_deve->pr_kref, target_pr_kref_release);
 			ret = TCM_INSUFFICIENT_REGISTRATION_RESOURCES;
 			goto out;
 		}
-- 
2.55.0

