Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874029;
	b=lv5n4kKIbUYeDYCEg3OP28Avnah5GMc1P77zdsfGyKroGzqMhGcCaTAKgFkXjy566qW1
	 DaMZe7Lyb9cWvNelk/2pX24xM+ER9xBgBA+x0sqVwXFVwZ4M3iGBDS+Vy82Jro1hIYssJ
	 GH+2nEtGSjR7L3SvcUSVqm4E/w82Yubb0dXRjty8d0zVCWIviaPtvVmSMCzv0lWCaScGP
	 4ZISoUNhclSCpd2yFnxE7YxI6Kci6AMYtOPO+SBwgs8aMAUBkBcIAPAB74ERVpYhU2Zux
	 XWzkUixX6NPsERPeqrMFT8EKDRF91Z2l4G5P0s+oi3syszcK307/tA52wKei6bwwFJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874029;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=bftaM2ARDwMcwpNorUcfbAhmyUwvkIxEmQ7KAzopSbI=;
	b=0mDYg1V4pZKXo5V3tBeGIIeH87+zwjU5YKo8Im85CqYOHYKzP47w3D1No5EtoddwPRay
	 +GbnRbl0oLbLczYVwKgZSkVsi30NT4lGcNJ+K8i9oPl8ruU4bBzKi3VBmPeTlqskz3yMk
	 P8tevh3w6gk3tzw+7L53Hjc6QdyGGxEvPjYQIUP4PNN3vPKs0C/d+8BsSiSDDym0ilhXh
	 +iGVD5ko9aFXPuT1txHzSIaXIt5fV4fpd2xd+BteAoLDJ3yIWmHacaeAEFM4AQbeMBLo1
	 3sKJmN1I2tIoyPrTqijtcV0ZppD4r0ICJi+HSi7s9OowXH9C+VDvoZZGTzxX9xAX6vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TJTqcA1o;
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACEB260D8AFF
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 17:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACEB260D8AFF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=TJTqcA1o
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f066274caeso25572285ad.2
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:27:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874028; x=1798478828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bftaM2ARDwMcwpNorUcfbAhmyUwvkIxEmQ7KAzopSbI=;
        b=tmTk9/Jj7UynSSfO4xmw6DFrmtSEq2m18MPQQ/sC9XBVOlmw5NJrDjimaTrfd2f9T0
         nBk0Rgm6c3XpwlipmNyS+9a25Z14mNPWSAkHvt9+Ue6vrkGwF1vDYBnuRH+4w6RGlK6/
         cWgkMBC4VqTOAxiW+bnKyzdlZ5Suhi9wFhuzpQyNcy4Z9Uw6mfAzQ9+znmR89G3rhMt+
         e0pIg9C29+OHeji8M4kj4EUSXUcvgsU3HbEHtf7Y7ZSqMc5I0tpyvfjwS59G1VxLy+3S
         TdIOSsuPOhi84OEx1W4zP4bfu2ANm5KJYMt6ioDuOd5n+EDnu9Rm+iMS4NnfyTfzQQP+
         0gVw==
X-Gm-Message-State: AB4q+uFHE2W6VzFXGN4BlcCEJ+zBQCYXjjxRsmCffUvA88wgbRBgS99W
	kkot8c4H8Rn6NZyKkoaARGWYr1ACccU8F3xl5QyolClmZ14F82G83ZWf+UvqovjPjwhrJTFy527
	boo3nqhQKFoxuW/hMZfH1CnhQYWWFHuOqCftdNvRi5uStUfOwx921jGBXtlD2RDMNdGBOUeRASO
	HtnVuUiyLVc0fCwXt2Rzl8LeKgGofM/10DHS6WRpfp4i3j8nO0B6B+Mo6Fqxmk1nT8CTcZRhSar
	5L7KwWbMmJ2TYtmOeQ=
X-Gm-Gg: AZFdTZe2m6bg3oVyIZ4ViiI7ryNc7tOU7ywxCbG3fm+ka4eoV0JIwN40EYm7CMJr6oU
	vNyxjv5MLXlcEnV8Xs3kMMSM5Px+YQquMBU3OTJDx1nW2UOUnuUhufDQ5E9+wEul3e2Tt0SAfbS
	UbC+mDJLfEOGRutPzkmDrEd3weJWjyNyKQaJvo60KppgimOXDI/GaAxoUPSML7lK9LGJ4JmegIx
	ViRsw+nhSfiygrKWjrTjVMNC01u7CmEi3Q1H1WVRlrweXBoqFAX+g6IYlHuoE5QHBJhpt+UxEqh
	TuGH/js0p6Q7NBwmB8/DeI3RpPgrFfQW8NHZbGbj40WTUFZjXibIrg5gOS1InYPhb1r2lzoOcsM
	fphjNVVy+vEtb+afAK0G88GPrr6Mg5yW1rMQi8dGjRyHfpXfEIQJVFk+9pr0ZQLDhsy14MecGNy
	cENnz6YsIErz15OxL+ZXS4uFH1YhJOX0uVdGWjGp4VTHmo2XzbXkg=
X-Received: by 2002:a17:902:dac5:b0:2f7:1d68:796c with SMTP id d9443c01a7336-2f71d687cf7mr38758385ad.36.1797874028012;
        Mon, 21 Dec 2026 09:27:08 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f58a210c6esm3527045ad.39.2026.12.21.09.27.07
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:27:08 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-139b62317d0so6914588c88.0
        for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 09:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797874026; x=1798478826; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bftaM2ARDwMcwpNorUcfbAhmyUwvkIxEmQ7KAzopSbI=;
        b=TJTqcA1ozqOmQJceDoAqyIl9cx2mDIoxBzSq/cLK2H0R/TetIhkKhJ33iNnvKTT/AM
         atWQmaQjPjUa2Y0qTbR9cvxo8Syhl0bnlo/A6Es5LQzb/ICLjW949RY1EeWN6kdDhDQh
         QFc6pZAwz/I+ExBAOh40L0ZKZ5mRc+MTVxftM=
X-Received: by 2002:a05:701b:4650:20b0:1b2:6cba:7f48 with SMTP id a92af1059eb24-1c1c458e6c6mr6994784c88.31.1797874026403;
        Mon, 21 Dec 2026 09:27:06 -0800 (PST)
X-Received: by 2002:a05:701b:4650:20b0:1b2:6cba:7f48 with SMTP id a92af1059eb24-1c1c458e6c6mr6994741c88.31.1797874025570;
        Mon, 21 Dec 2026 09:27:05 -0800 (PST)
Received: from dhcp-10-123-20-109.dhcp.broadcom.net ([192.19.234.250])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm15997222c88.2.2026.12.21.09.27.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:27:05 -0800 (PST)
From: Sweeti Vandure <sweeti.vandure@broadcom.com>
To: linux-scsi@vger.kernel.org,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	Sathya Prakash Veerichetty <sathya.prakash@broadcom.com>
Subject: [PATCH 11/12] scsi: megaraid_sas: fix incorrect struct type in megasas_debugfs_release()
Date: Tue, 22 Dec 2026 07:04:59 +0530
Message-ID: <20261222013500.1464892-12-sweeti.vandure@broadcom.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
References: <20261222013500.1464892-1-sweeti.vandure@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

The debugfs release handler reads back private data using a type that
is never defined anywhere, instead of the type actually used to
allocate it.

Use the correct type.

Fixes: ba53572bf02d ("scsi: megaraid_sas: Export RAID map through debugfs")
Signed-off-by: Sweeti Vandure <sweeti.vandure@broadcom.com>
---
 drivers/scsi/megaraid/megaraid_sas_debugfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_debugfs.c b/drivers/scsi/megaraid/megaraid_sas_debugfs.c
index 81698cd83f5a..80725749b316 100644
--- a/drivers/scsi/megaraid/megaraid_sas_debugfs.c
+++ b/drivers/scsi/megaraid/megaraid_sas_debugfs.c
@@ -79,7 +79,7 @@ megasas_debugfs_raidmap_open(struct inode *inode, struct file *file)
 static int
 megasas_debugfs_release(struct inode *inode, struct file *file)
 {
-	struct megasas_debug_buffer *debug = file->private_data;
+	struct megasas_debugfs_buffer *debug = file->private_data;
 
 	if (!debug)
 		return 0;
