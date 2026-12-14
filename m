Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232128;
	b=AtaizzYZ2yuS48MbC92yhLYJwebNRflZCS/ovAWh0C1v6xYAZjVAXNPfF5hepPjCrOYQ
	 eJoEDgJj6wxbsOI5dWsG++Av7uycpS+7ZqHF0AwhMop/BVAyEjdcEQYwnLdY/5gx8fBTT
	 SCGhUpb9yDaSD6F1Wnr07eieGoa3kPeGRBn0bk/B2K5bFwkq66WaJ53FR02FYBYJPPR9a
	 kOrbx3AD3mMctcOCXW+pR7C0Dn0eIqWBAyZLuqQwABweHB/rWc7XAxJE6BMqkfzh8Vzjl
	 XHaJ1h1VRz7HKw6a3fK+UuDKnP5CgVfruBODOurpWE0a/3h93SLKahUlzcWXbchoH6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d0muXEicF9/SDnO2gZlKtUnLbmkysL0remmq4f7F/fM=;
	b=beX1DlE8TkaaefqlXoiIE/+3OhIQwQ4kt9yABylk6s3eAemNL0Tk/kc7RIM57YXJhkNC
	 4EAsh3oFxzsqEaoFD8K42AMNTYJDodwYUIuH2imALSr12V3hcMe2En4E/AcZy1chsppDz
	 kTUltk/vddDCvhM5KbsD+Yy7O4Q6J3vsp8PMXoBmC6kxHCzqIDRlxL1Dl6tX8JZbXrjq9
	 tTCmgo+S2ydcV77UYI74L82/E/p+/G6d3t91IMzhlBRHMm5BCWXIjslcfzrFMI4ISKuoA
	 +nu0mVhv9xzCAewakwCfmajquDi7upcJ1SYpcYm/u2+vLOdzsV3LFANcLdDkuSo8d+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=InNx8BGn;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC71F606A327
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 07:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC71F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=InNx8BGn
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1650480f8f.3
        for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797232126; x=1797836926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=d0muXEicF9/SDnO2gZlKtUnLbmkysL0remmq4f7F/fM=;
        b=InNx8BGnmpZ3KFIGXhm7DVceCGuABXgVXRApZ13S54fKl55l+MhZTmSfSaWkYUIyCo
         zdAf+6L1NKSm8s9kkL81JgJY+qRot7S1g53B6i5aKwFnxeSxz+bWT149RrETSV/DP+KB
         PGkePdgK2yPQggAiMEFQkTA7LHd/SMDQA6ifrpmmThSuumTbY3QQwm5nR09cXZUDeLl5
         +zDBFqyZg19OmSU2Q0lj/Ykv1gcjOeW+4J5pzpcabcqjpQ0SLMLeYlplBIMtOpwWuCWb
         lulkbyqFE0tQWqsOCfiqZjA+ryDkgndKeMu2dd9LKm5DcaZV9XnfLD3xMnYDL+/fimYP
         /rfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232126; x=1797836926;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d0muXEicF9/SDnO2gZlKtUnLbmkysL0remmq4f7F/fM=;
        b=VdWG2hrr+vNYnFcVaKsONXVrbdHtuvV8dm/n5X83bXYFQq8n79z0TrKajwIc8Q6C2c
         QqrwP+BOGbTDv/CUvDvY7hFy/f/ClmEH3Z3vAbvyktNN5IQUXEtnmC0vLvsKezj51wat
         3N3gbxPA96Lvk3i+BYgcKTmJvJRgCM+dN6N8x/A73jY0LZD2CBV5N7tbXIzz5I9X/vrg
         PS7O8MagsxV7L0rAh2sqLrG1jnhQohlkSXWAp2WVE+EoKgMny1nIlaPRoB1x+QO3DuEa
         wYmhigwxbMLYmwKLfZSB/0sU45fLH5Dx6sEVoiOMjXktMgF7QXfdCi7R0UowtfrZGfC7
         g7hw==
X-Forwarded-Encrypted: i=1; AL+hErEnr+38Nyp7dzAK45Ba9EKfRHzHx6Y0hG5BmG9ILbXgTYnCiyPyzFQao77K4CPt2QBPqByboIhLV5/t@vger.kernel.org
X-Gm-Message-State: AB4q+uHvba9K1FcXvz0Wkz6Ljd5aszLcDtuaCUUONjZk9/qif1d457BI
	3fE894omGg8QdE7LgeYXI8Ru/gQeqC0mhJ8RRwDLvfLbzwqMtsj3TLVZ
X-Gm-Gg: AZFdTZe7ZgsZaGvZWU+mc9n2CiN2EOU4Vl+7fAuxYO027X3XjMAeEzERYatbyzIPsSm
	rrLRRWuriaks934rfgK2CZ8OoOvfJMnFUvR8fLFUyfo+KMYxINCgVjAMWLQ2yd0PXqyOZrVuL/e
	0bHJdBWM2Te8IpFUe92OwyqYAPm6xbR0VZ5dtPF0hC0zqwGrc37uBesEu1jnoLCgVxC3I/3dtsC
	jxKHnxePeq4nf5WemunujHd8m+GlwUpbpp29wWzoxrvs6aCObMtszLCywUUl2xCLPqo0YzN/xf8
	xkYZvY323Fj7ov+VcT+kgJRf0dA2xUQmm09WFfR65UyXHIE5RO4y7r4ltMTOe6f/5NUch3DmKr0
	tRyDlRkkWnAq8fzqCtLgMQBNp3csg1Co4xFhJaJCyIVK6uURgAm/BHalY2IC5ah6PhZf0C12gIz
	3g/xQ9vVn1abDxjWrqovJ1iGBx5AxZ2weiX8YulkiKqvO1o56YqSuXwlvK0k45I0mDwJOcvHV6e
	rNVxOVk7hlk9wp0fsLTYi7ej4e92pbYsiMIlck5EO0rn5NAKk23nujGnAihQiaj4WuD0K1ax4N9
	MDI6txcwPaW+7V/BdoPSQRydtS8CFFQwHrQm02omBGxo6SBwvU9fJZxn578fkq3q6kgyTM5Q
X-Received: by 2002:a5d:5885:0:b0:48e:3767:d885 with SMTP id ffacd0b85a97d-4e4e884b32amr8852611f8f.53.1797232126088;
        Sun, 13 Dec 2026 23:08:46 -0800 (PST)
Received: from zzz-VirtualBox.. ([94.243.13.237])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d73adc9sm8035385f8f.58.2026.12.13.23.08.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:08:45 -0800 (PST)
From: zzz4android@gmail.com
To: Sathya Prakash <sathya.prakash@broadcom.com>
Cc: Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
	Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>,
	Ranjan Kumar <ranjan.kumar@broadcom.com>,
	James Bottomley <James.Bottomley@SteelEye.com>,
	Eric Moore <eric.moore@lsi.com>,
	MPT-FusionLinux.pdl@broadcom.com,
	linux-scsi@vger.kernel.org,
	Peter Zmanovsky <zzz4android@gmail.com>,
	stable@vger.kernel.org,
	lvc-project@linuxtesting.org
Subject: [PATCH] scsi: message: fusion: Fix out-of-bounds access in mpt_sas_log_info()
Date: Mon, 14 Dec 2026 12:08:43 +0500
Message-ID: <20261214070843.4643-1-zzz4android@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Peter Zmanovsky <zzz4android@gmail.com>

mpt_sas_log_info() uses the 4-bit originator field of the IOCLogInfo
word as an index into originator_str[].  The array holds three entries,
matching the defined originator values 0 (IOP), 1 (PL) and 2 (IR), but
the field itself spans 0-15, so values 3-15 index past the end of the
array.

The guard that is meant to reject unknown originators is inverted:

	if ((sas_loginfo.dw.bus_type != 3 /*SAS*/) &&
	    (sas_loginfo.dw.originator < ARRAY_SIZE(originator_str)))
		return;

It returns only when both conditions hold, which is precisely the case
in which the index is already known to be in range.  Every unsafe
combination instead falls through to:

	originator_desc = originator_str[sas_loginfo.dw.originator];

On the realistic path the first operand is false anyway, because the
only caller invokes this function when ioc->bus_type is SAS, so the
guard never fires at all.  The default: arm of the following switch
does return on an unknown originator, but it runs only after the
out-of-bounds element has been read.

That read is not a harmless stray string pointer: an out-of-bounds
char * is loaded from .data.rel.ro and then handed to printk() with
%s, so a reply frame carrying an undefined originator can fault the
kernel or expose adjacent kernel memory through the log.

Fix the condition to OR the two failure cases and to use >=, so the
function returns for a non-SAS bus type or for any originator outside
the array.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: 466544d8898f ("[SCSI] fusion SAS support (mptsas driver) updates")
Signed-off-by: Peter Zmanovsky <zzz4android@gmail.com>
---
 drivers/message/fusion/mptbase.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/message/fusion/mptbase.c b/drivers/message/fusion/mptbase.c
index 9b3ba2df71c7..2977b19daff9 100644
--- a/drivers/message/fusion/mptbase.c
+++ b/drivers/message/fusion/mptbase.c
@@ -8076,8 +8076,8 @@ mpt_sas_log_info(MPT_ADAPTER *ioc, u32 log_info, u8 cb_idx)
 	char *sub_code_desc = NULL;
 
 	sas_loginfo.loginfo = log_info;
-	if ((sas_loginfo.dw.bus_type != 3 /*SAS*/) &&
-	    (sas_loginfo.dw.originator < ARRAY_SIZE(originator_str)))
+	if ((sas_loginfo.dw.bus_type != 3 /*SAS*/) ||
+	    (sas_loginfo.dw.originator >= ARRAY_SIZE(originator_str)))
 		return;
 
 	originator_desc = originator_str[sas_loginfo.dw.originator];
-- 
2.43.0

