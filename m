Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639833;
	b=m/P9G3WBWwRKMTUQuO3F00QQdwauuHwgZ3yDF7wwbSAc5MSv+4I1ikD4j6adqkE5dejd
	 /Tzt6Yorev4a9MrpLFLsjd+F44D/X3q8Il5PjzWzjhD9+/eybdrua4LbFTIqoZ/nskgJf
	 S5wZAF5YiJ/G4fvjSf+yrG0llOJIkaos/DnvCa+ho1ba0i4hbHVqaMqMzVdhnFQAQIIK0
	 STNE6VnCH73W0b7roB2Y9fymBkPN7xFDEDxJGrfV2AQzoCkH59qXcg+7VSOJo92sPVfiu
	 U4adQYeaszP511/UxKLLQasRkF14jczhHWzqrWrijD7GAa/GJFG0gKei9uK0ofC7Ghg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xew2wz+iLCs5tm5lBdft9EnOhwqEuCbOXfsm1bLUfHM=;
	b=Gh6FUrN/1/a18f3mXlOcZA2yMtUokLumrwZTtKAL7dnWgjATAVZaOBXfTuKoppiGWynK
	 ets5EcZa/hRLy9zqaBJoACpAVD3ca/sEz3TQzEJJtyl6pCpJ1tZeu7PEL12xaamQaH5sY
	 WuOe0PKi9ze9jxAsk/52X4sBbdbwKyLyyYeQus/syvBaMTAiMQjunNF6V92brC/klTYsL
	 yfGWcQGtxWg786Q/6+XMzlHpVUcOMCp491Sd+v6813IvfxPnLASBLQqrsfOeiKwNNdQ4w
	 AD0iiTbvFOGnbCkkUKU0i2S/sl86NjkF6T8P3bRDp0QGDGR5UzXdBdMTKy2FoOh/Y5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+z7AU3m;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D05606A31F
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 10:37:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42D05606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+z7AU3m
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0918f9e6cso12500025ad.1
        for <linux-scsi@vger.kernel.org>; Mon, 07 Dec 2026 02:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639832; x=1797244632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xew2wz+iLCs5tm5lBdft9EnOhwqEuCbOXfsm1bLUfHM=;
        b=y+z7AU3mdl/UIvHx9U2SAK+jEVdtMIuZ1TBxyFeSh3tDfwczfWdIFnPw1Mr067JtYR
         JkZTU7W1qZfnkH6zqV6NpP+pz8/PzU5Y8hwNg40V2ocn8+mv4iyirq2AiEa1ifwMGZHy
         VOeVcvxRFsS7tmXpvoAaTF2efuY3nbUQjGdwe+jY+MhCgvEb6KZx+1S1XRwdiUMEZNDl
         Dk74fyjgW+BRhjVV4ZH3gUuEKduvrcmIV3a781JqdHfBGW6n/S0nq+UGV8DH46c2H2zr
         w+b+JNgC8JArsDr/SuzaunRgx5hqpAYKtWBVQuyVGCncDFXdKeQJOO3Mlr+2ZYIBrjT4
         r5Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639832; x=1797244632;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xew2wz+iLCs5tm5lBdft9EnOhwqEuCbOXfsm1bLUfHM=;
        b=fY5P4AlWe1Xk6TSID/ZeOcaY08zYR+eWpLxkZKYrmvqvzAmZ1K5yUhKZ4A6O3emKEY
         4aQzsD46FVT3QZ7Nk5N8k4kp0aanAXSVjYxC1Sdshegpl5tpqmvCeTO9XmH/LCSG18MK
         ZEn0IFH4vmHwiQx6uvh15Z2A2gkNNxlTW7tim0bpheG0LFlRucRzP68a9GRkzu161epB
         vJHZlZ7XarKB+srx1vi+VCjrMYXoXBNJ1Q1uXkeM1amEMgH5Gez7RngopCH1ZGYxYjwq
         3Dx3z2rnqan0qmY2/PG4yzvGsaSILrqvb2WwW9dmMQ3XGBuocdct7j3DAa/eLHwhDJW7
         AVfQ==
X-Forwarded-Encrypted: i=1; AL+hErF/X1vA90EMzzpDczCy2bkpvHW+NAGFRRY8b9BXH3ekOIrG32a7dfmv0ksO/EtEDrxsc6sRjiFKDm8g@vger.kernel.org
X-Gm-Message-State: AB4q+uHI3UaQKsc34Eg1jb728TRecrVkHzAIsrRPwGxQWqiCalwbajU7
	AtjCr6XFiy3vPIfJ/o8xsjpcmpNb1ywko5BsvLdIS3W39ZC40HgNXfXV
X-Gm-Gg: AZFdTZcccwA+7FrcG3abXP2BiP1E/hQwXyIPMQOoCKf9pTpJoka0lBv9lOOyI4yvrGa
	QV9GSLotBmFj7mDEzvt3ToiO3qJ17sCqueZLammhqggI8lZC2h3W5oJypN7Eq4vgmehWe5jAwMd
	9NdPHnoX14VLphQVMu/z0e9LKf+TFQk0AMN5glUDhBVrJpFSHFUpwYE8axbwkz30A4Zj85dEtfA
	CTSjgsvoQNf4jX32rxTMFBH2ofWoAFftWkHO6vPcKO48d6MM8jjuWPeJSjDRm/3oxO1iDKMaQDY
	LWNPkzrdEcmx6jpe5+NAZgj1YmXpbDcDqb/0MTNfWzsIfGE9WsosodUfh+pcztOKp+1h+tQOm1X
	fJfXn2TPfwJ28CieSK/QzVDQYpqDFiAj3AXMUet8rXElM5BfZVzZa0lAuEPIzWkWzKMpEPkEB0n
	91LEBhQqlhJt77n1wqfJVb8kqMzTAR4nQxN4WLb05Gt+O0tSePvVnc6iTqm/XcVrZCn0vdGvXuW
	Ti3PeFXzkiYAEh+nBQEn9ilPPck1L/t2dnKAK3FeCh3mFbBWID84oGgtry/0bhHdVzfaM26S23R
	mGHYPkgqvx1nYninHpJC+FC9ExD9OUYaxBmvTnKXKqbdY4tVDRBOBFtqI+6kq9gxAuj7ONxFwg=
	=
X-Received: by 2002:a17:903:1ad0:b0:2ed:4b23:c417 with SMTP id d9443c01a7336-2f1ba0c8601mr85031495ad.11.1796639832241;
        Mon, 07 Dec 2026 02:37:12 -0800 (PST)
Received: from nb-x1-03 ([181.120.144.175])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de134963easm5595525b3a.48.2026.12.07.02.37.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:37:11 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Ram Vegesna <ram.vegesna@broadcom.com>
Cc: "Martin K. Petersen" <mkp@kernel.org>, "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
Subject: [PATCH] scsi: elx: efct: Use attrib_to_tpg() in the TPG attribute handlers
Date: Mon, 07 Dec 2026 07:37:05 -0300
Message-ID: <51092d52-855f-48e5-b624-081b43300724@gmail.com>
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

The show and store handlers generated by DEF_EFCT_TPG_ATTRIB() and
DEF_EFCT_NPIV_TPG_ATTRIB() get the portal group with to_tpg(item).
Those attributes live in the TPG's attrib/ directory, so item is
embedded in se_portal_group.tpg_attrib_group, not tpg_group, and
to_tpg() returns a pointer 544 bytes too far forward (in an x86_64
build). tpg->tpg_attrib.<name> then lies past the end of struct
efct_lio_tpg: reads return whatever is there, and a valid write is an
out-of-bounds write that leaves the real attribute unchanged.

On an LPe31004 (efct bound through driver_override) a freshly created
TPG read 0 for all six attributes, although efct_lio_make_tpg() sets
five of them to 1, and writes had no effect.

With the fix, values written to attrib/ take effect. Of these, the
driver only consults demo_mode_write_protect, prod_mode_write_protect
and demo_mode_login_only; efct_lio_check_demo_mode() and
efct_lio_check_demo_mode_cache() return 1 regardless of
generate_node_acls and cache_dynamic_acls. So setting
demo_mode_login_only=0 now lets target core map the TPG's LUNs to the
dynamic ACL of an initiator that has no configured ACL, read-write if
demo_mode_write_protect is 0. A targetcli saveconfig.json written on
an unfixed kernel recorded 0 for every attribute, and restoring it
now applies those values, so such configurations should be reviewed.

Use attrib_to_tpg(), as tcm_qla2xxx and iscsi-target do.

Tested on the LPe31004: after the fix the defaults read back as 1,
written values read back, a value of 2 is rejected with -EINVAL, and
with demo_mode_login_only=0 an initiator without an ACL sees the
TPG's LUNs.

Fixes: 692e5d73a811 ("scsi: elx: efct: LIO backend interface routines")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/scsi/elx/efct/efct_lio.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/elx/efct/efct_lio.c b/drivers/scsi/elx/efct/efct_lio.c
index 67d686dd6..5efb7a7d7 100644
--- a/drivers/scsi/elx/efct/efct_lio.c
+++ b/drivers/scsi/elx/efct/efct_lio.c
@@ -1468,7 +1468,7 @@ efct_scsi_recv_tmf(struct efct_io *tmfio, u32 lun, enum efct_scsi_tmf_cmd cmd,
 static ssize_t efct_lio_tpg_attrib_##name##_show(			  \
 		struct config_item *item, char *page)			  \
 {									  \
-	struct se_portal_group *se_tpg = to_tpg(item);			  \
+	struct se_portal_group *se_tpg = attrib_to_tpg(item);		  \
 	struct efct_lio_tpg *tpg = container_of(se_tpg,			  \
 			struct efct_lio_tpg, tpg);			  \
 									  \
@@ -1478,7 +1478,7 @@ static ssize_t efct_lio_tpg_attrib_##name##_show(			  \
 static ssize_t efct_lio_tpg_attrib_##name##_store(			  \
 		struct config_item *item, const char *page, size_t count) \
 {									  \
-	struct se_portal_group *se_tpg = to_tpg(item);			  \
+	struct se_portal_group *se_tpg = attrib_to_tpg(item);		  \
 	struct efct_lio_tpg *tpg = container_of(se_tpg,			  \
 					struct efct_lio_tpg, tpg);	  \
 	struct efct_lio_tpg_attrib *a = &tpg->tpg_attrib;		  \
@@ -1524,7 +1524,7 @@ static struct configfs_attribute *efct_lio_tpg_attrib_attrs[] = {
 static ssize_t efct_lio_npiv_tpg_attrib_##name##_show(			   \
 		struct config_item *item, char *page)			   \
 {									   \
-	struct se_portal_group *se_tpg = to_tpg(item);			   \
+	struct se_portal_group *se_tpg = attrib_to_tpg(item);		   \
 	struct efct_lio_tpg *tpg = container_of(se_tpg,			   \
 			struct efct_lio_tpg, tpg);			   \
 									   \
@@ -1534,7 +1534,7 @@ static ssize_t efct_lio_npiv_tpg_attrib_##name##_show(			   \
 static ssize_t efct_lio_npiv_tpg_attrib_##name##_store(			   \
 		struct config_item *item, const char *page, size_t count)  \
 {									   \
-	struct se_portal_group *se_tpg = to_tpg(item);			   \
+	struct se_portal_group *se_tpg = attrib_to_tpg(item);		   \
 	struct efct_lio_tpg *tpg = container_of(se_tpg,			   \
 			struct efct_lio_tpg, tpg);			   \
 	struct efct_lio_tpg_attrib *a = &tpg->tpg_attrib;		   \
-- 
2.55.0

