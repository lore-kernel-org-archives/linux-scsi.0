Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203117;
	b=Dv+Zz7FN76TIPI9xOIwEiorQOZa8qtaEA+O60VSOnAEtXoffOj0MxZKGOrXT2jPTCTmm
	 Yi84AO6IPBoXDw6NEVTPbxLmO/7YxIMFGJQ3b+vQVwpI/rt+PQdmG6ykTgx2Ld+6cSmvk
	 HWFc9OxOKHmiC0XAl3aG/vlK9yjjGtEFH4MGdw/47wKoGPc+028vj+sMQIlSYsk7hDfUm
	 kcvU6SrES60hkeMYa0okrHoTz+CStgZnoqbc/Z0cicCW4V7NYo6ruWCs9fFyaq4+xW8Sq
	 t8peMrJZvvYqnU2pfzeBWssSCYlqI/0cyT6DjxYALBxtHNgkxL+eVrSYlxl1gBdw2og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v3T72NblzZuja8NWubCcQjgLkH4dZ9XFjb21Pzt/2Hg=;
	b=wTN4/UmeYYg+aR8X46Rpg3P5W2tjyxIBpDMMzRm9yvAhdc4462DebR2Ngd+g7+g7q1dk
	 Aof/TMOhMaY45kr5pxo9nVu3xnBJ7B8ad1JkHBxKvySqq3tHL+p0t5OWj0T5nNntF2cOa
	 +BrpFeKrFy80NmMb8Jb092FP0UAt717HxEdkDv3tf//duZhTsAT5jAMYtZTdyZdUIdLbi
	 7QF8JhO5wcBJQKZ4cEvnb2nnUWYeCxN5LEkKY6+A8c4Lj039duqc09I5r/1gqFq+KFZWk
	 u9B+VuPuvfT41pNp0QCz+9YRqVAC9fIbqdHyRlgzvF5J+5+mhlSJePRpMNODkbuuHOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o6RYrCHF;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8936606A327
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8936606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o6RYrCHF
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf36e63so4225709eec.0
        for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 15:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203116; x=1797807916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v3T72NblzZuja8NWubCcQjgLkH4dZ9XFjb21Pzt/2Hg=;
        b=o6RYrCHFjuinLS27QN+AUoC0x+niFvDCq6kj96cxVIjX4IK5jEni8GmUhBWiE2IYHN
         VI+ulN1aHjRPpWqtlGpfDE5KX7WJdXRTfeNJcu9vT8qncypVxo0m4GWXKYFfV0fNp2Uv
         NpW7r6ou3TEsptTEd+Zx4l51TvNQ4RfI39U0Q1qqFXDvt+yqlI5wwL5ap3+vFSaswK/0
         JDsARspjgtyvdNOHXMdouc7xF0YVh2sNdMMli8N+JWSiPdY69/NTGPaAwlYXPdjlbmnR
         Dep0IiLQYw96Jx7h1nHwvKeYUH1uX+CqvSweeNfz9DiEKwnzoIqW/kj0ijXg5clf/9st
         MXcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203116; x=1797807916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v3T72NblzZuja8NWubCcQjgLkH4dZ9XFjb21Pzt/2Hg=;
        b=o6vqEVOZgT3/PhWpHJWe2qXweOcm2rbJnb3nrRh4t6TI9RNhi/k00Swy2ZbH0R6ulX
         zxNPsjIVhxjOLh6+huiJTR70YCG6m0aIsZ4itG+agLK1M73cakmJofHxfx8iB7F8+HLO
         WdZWNyoSnoJyixFAwbUW7FzeXJ0OP5DPyctfSk+BizAkzfFEciQAe8efKTYX1ndT0mXj
         rXmYRPghKJ7J4M7PkNM36ysK7Cswhh+x8kq2cpKQO1P0YTnII4sBOsXv0027THOkJxGn
         IvV14SVNxOrCzVcNNM+Nvg3ky+Bv4oEqXjszsOTDnlBYOogv0akgiq02b+jYLC1ogIHw
         l6lg==
X-Gm-Message-State: AB4q+uGlX28+0cyoPulIQM8UkGoEQBXZVa0z0fyoDqDJ/+gQKAsKMVax
	R4J0EPsO05fUfsprAJsFnllI90NN2LRKI9UT2V146+wYyxUEQLEZHl3Ez8kfLQ==
X-Gm-Gg: AZFdTZeapyUMAu9BOyYrCxj3XoQDkn3lgkLlJsHuDMEldCMysr6rvCkawRgL8Rcfyqb
	gW2noEdW1sszhIJPhYHA6N1Mz6O4jL5RnYmJKBQ7XmKURBQZsUe4VfmYw+8i5CHddNPBILIboro
	+2Qhs1GtOaeqBU3tx2UC30d8Bm40a5yaP1YIcyx4PsNa0Ielv+CpaE2HjhCWfIGUrBEz9KA/Siu
	8liJ0hvny+t2Ri9C/3ZezcfRGmaJ0yLtSodslkCEc8E4G6rQo11EEjr7THpFotaWXv7qJvS4ZDK
	fY16bJo8rmK26YLuQ3AOPlssmsoy1fPSNYosd1628ws+9dWFTp9r2V1tCBTlpN0Eiq8yQmp4sUf
	Vau1JT9KaGfMZ5H+ednAYwuOkhxH24+zGkmd0KHS6gK7EXFt+v/6zNnlgJ8auHmdAzUs4oY8XSq
	n7Id5aLggMp8ztp9G7tTCsOa32JjWz2SbHIjTX2moxgoGOJsoepi9zH6zgyRqIjXLk1lActXTOp
	w/N982Tu+Nfs1W9KcfdVxi9J9PrK7ms3AuZiMJ90nzS3z/ftfkHZdrn3iugNYtITGCquOKEeSjx
	9IL+8rxyWeoJinfcspBZyvhni/cIGYjkdVYiQqqLRayY/P4rPm15bSgoDbqdAsVD7i5KtkdkrCh
	CWYCHmDCz6j5+PhpQlcFl94uxkkBjZtCOoA==
X-Received: by 2002:a05:7300:3b1a:b0:386:b494:8642 with SMTP id 5a478bee46e88-389fc90a273mr5216358eec.13.1797203115757;
        Sun, 13 Dec 2026 15:05:15 -0800 (PST)
Received: from dhcp-10-231-55-133.dhcp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm25873961eec.4.2026.12.13.15.05.14
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 13 Dec 2026 15:05:14 -0800 (PST)
From: Nigel Kirkland <nkirkland2304@gmail.com>
To: linux-scsi@vger.kernel.org
Cc: jsmart833426@gmail.com,
	paul.ely@broadcom.com,
	nigel.kirkland@broadcom.com,
	nkirkland2304@gmail.com
Subject: [PATCH 03/16] lpfc: Fix potential stack overflow in lpfc_decode_firmware_rev
Date: Sun, 13 Dec 2026 15:30:09 -0800
Message-Id: <20261213233022.89178-4-nkirkland2304@gmail.com>
X-Mailer: git-send-email 2.38.0
In-Reply-To: <20261213233022.89178-1-nkirkland2304@gmail.com>
References: <20261213233022.89178-1-nkirkland2304@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

        lpfc_decode_firmware_rev() can cause a stack buffer overflow when
        called from other paths with flag = 1.

        Change the copy loop bound from "i < 3" to "i < 4" so all 4 words
        (16 bytes) of the firmware name are copied. Additionally,
        zero-initialize str so a missing terminator in the source data
        cannot cause an over-read regardless of the loop bound.

        Replace two sprintf() calls with
        snprintf(fwrevision, FW_REV_STR_SIZE, ...) so a runaway/unterminated
        source string cannot overflow the destination buffer.

        Update SLI4 path to ensure a correctly terminated string.

Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>
---
 drivers/scsi/lpfc/lpfc_ct.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/drivers/scsi/lpfc/lpfc_ct.c b/drivers/scsi/lpfc/lpfc_ct.c
index f709e5087577..e08645eba157 100644
--- a/drivers/scsi/lpfc/lpfc_ct.c
+++ b/drivers/scsi/lpfc/lpfc_ct.c
@@ -3479,12 +3479,15 @@ lpfc_decode_firmware_rev(struct lpfc_hba *phba, char *fwrevision, int flag)
 	lpfc_vpd_t *vp = &phba->vpd;
 	uint32_t b1, b2, b3, b4, i, rev;
 	char c;
-	uint32_t *ptr, str[4];
+	uint32_t *ptr, str[4] = {0};
 	uint8_t *fwname;
 
-	if (phba->sli_rev == LPFC_SLI_REV4)
-		snprintf(fwrevision, FW_REV_STR_SIZE, "%s", vp->rev.opFwName);
-	else if (vp->rev.rBit) {
+	if (phba->sli_rev == LPFC_SLI_REV4) {
+		char opfwname[sizeof(vp->rev.opFwName) + 1] = {0};
+
+		memcpy(opfwname, vp->rev.opFwName, sizeof(vp->rev.opFwName));
+		snprintf(fwrevision, FW_REV_STR_SIZE, "%s", opfwname);
+	} else if (vp->rev.rBit) {
 		if (psli->sli_flag & LPFC_SLI_ACTIVE)
 			rev = vp->rev.sli2FwRev;
 		else
@@ -3525,21 +3528,22 @@ lpfc_decode_firmware_rev(struct lpfc_hba *phba, char *fwrevision, int flag)
 
 		ptr = (uint32_t*)fwname;
 
-		for (i = 0; i < 3; i++)
+		for (i = 0; i < 4; i++)
 			str[i] = be32_to_cpu(*ptr++);
 
 		if (c == 0) {
 			if (flag)
-				sprintf(fwrevision, "%d.%d%d (%s)",
-					b1, b2, b3, (char *)str);
+				snprintf(fwrevision, FW_REV_STR_SIZE,
+					 "%d.%d%d (%s)",
+					 b1, b2, b3, (char *)str);
 			else
 				sprintf(fwrevision, "%d.%d%d", b1,
 					b2, b3);
 		} else {
 			if (flag)
-				sprintf(fwrevision, "%d.%d%d%c%d (%s)",
-					b1, b2, b3, c,
-					b4, (char *)str);
+				snprintf(fwrevision, FW_REV_STR_SIZE,
+					 "%d.%d%d%c%d (%s)",
+					 b1, b2, b3, c, b4, (char *)str);
 			else
 				sprintf(fwrevision, "%d.%d%d%c%d",
 					b1, b2, b3, c, b4);
-- 
2.38.0

