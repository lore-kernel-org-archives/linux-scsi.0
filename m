Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659906;
	b=jZ7Tond0gsUFwkX9A++FUvI49hEYJFFS4S84/7d68gkcMhRf6/CPxF5A56FGlDYY6q0I
	 dT24YY7GJr8KxoOwRG3kgwwwTsdtHQgeuqAZh0NuXddJuojsgkdi2b3aJxKNllXAq73J3
	 +4lsa+Hit7cYgca+H6mZlqodgWhpG2Qtoz0Ia/q2fVwiF1HJ994rIyyuqleYR+D9g5AA0
	 qE9UZXrZHf3GEK4T0nR9c0LOCAqiNXHu9lXS+ZpOi0elnlSwVBku/Q8yR72+Cu1WvKtu3
	 diMbdZDfsKEI1G/EaQ6R92WmuHtF2ew/H5JrSpogc0zLWOdzUBxAXKwWfLUYw03OFFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Patchwork-Bot:Content-Transfer-Encoding;
	bh=vI78h+8gkq+sQ4hGsgYX+044R0w+VP6wE2PKqvaJpVc=;
	b=z+jHGZXTXgy1ijMhcC9SQxCrcAchDeYAtKEhTqPdG0RT8SYzSJfph0Z9iBZuMZFrgpSV
	 ndWpGPwwBqwwtremEDfEHhkq6dZVgflt6A358toXX07M32NCyuWGArFIZEGCCVq72eQ1X
	 UYoKTg3l8Sh8MRlfo7Ljdp4fnTUfOtE0/rVi8PR7k2vHFIWmj7/bOXd3qI5JjByCWuS7+
	 Bxhhk4U9/TuDv4Hby+mkYvytLgL5aJDUDuxLxUPACu5sMJeoRkQ9qoUEckG6TE/SZ1sJq
	 NYJkuIuCJJkpDPi5+epgSMisjLQp010R6AzC4qD1aX7QdEnP8YEskrmWJOcWHlaLCew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNR6by8L;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41EA606A683
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 19:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D41EA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BNR6by8L
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bf39370c4cso2760255e9.2
        for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 11:45:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798659904; x=1799264704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vI78h+8gkq+sQ4hGsgYX+044R0w+VP6wE2PKqvaJpVc=;
        b=BNR6by8Lm8wglKoBny4Dc1RcgOhP/Smm3P1Ls1GPiRRu64eU4Sa2lfG6nMXPma1KIS
         AQ/57NGn4CHIig3SsmTfuT99blreifloIM+tHJqg7pIHZNF2V2grt0E1XZqD3xrRnuCJ
         NAkB/FCovoMVE3Ovg16+8f9TAD1skoKEgvAZb+hNHXpTHwVBbtMR+vwRCsprvFDTCMVN
         +mibV9HUBU9Ms67PftpRhgJiink0O3KCutX19/SlsSnAuMAzZd38bJ4ZbOp0Sk4aMl8s
         anjhinNY+Z7CAzSUImV156ISBNDMIQd3kz7zC/FtqH4+6wdZukX0+a8Ks5DGP+gVbMZC
         SVRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659904; x=1799264704;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vI78h+8gkq+sQ4hGsgYX+044R0w+VP6wE2PKqvaJpVc=;
        b=LYyqOhuQCqwmNV88W/rYgx/v7q7U1W0NXl4dmUKe/x9q6l4nWfnfARruqLK2SZDFTc
         xfPQEfHp1dNp0zSuKu+Vi1b0XKVcIU9WP+PpZKhil4o1DJ9YsSTroknEbAJFBSVyu0ib
         bGcm0PskLSSEfl5Q9w6lFU+87GRM1wJ4YbIteKZVnGfe3aefJ274V7MIPVvvzlT38b9T
         ZIV3HVfmoiKGnfCkaOYVVaAh6YxWG6gbBwjMP9J1HwC1AEnIvfZh3vveAu1cHRuEfeGP
         YD9ZLdkWwOxrTKExbFGhoLBzzf2zc5nLkCOsQzorNul3+1/DM2mz0ilWd+tGvitRcIFA
         9IVQ==
X-Forwarded-Encrypted: i=1; AL+hErGYdMoF+KDs7B/XLCNUCALclrkq026du4cObTsl1BpVXmPxEWjX4gRzyE4tvSjFDn8WuqVBZhZObFEj@vger.kernel.org
X-Gm-Message-State: AB4q+uHrsnI+LijquSn0vL0n59n+dtPj1JulS/kY9E4pmYuMWH9Y2lWf
	qcesXjAtk/T0OEkzv/epUqt9hyLN5B2I0OooKNGr2i01Eb1I4/C0br+J2lu44FmOOA==
X-Gm-Gg: AZFdTZfO2euq6d8Uqfmbd/7bs9MucwNZKAd/6U6g7nXqKx4mRlRWoHGFaVa8353BtaC
	0VCB+D4ZtxMW9r6YmsqCt6b16g1+zqOu9EqdH2gUQq9U4FFoWRuVLYrkVEWhV7xAll7MAtUjkVn
	M+79ImyypqKU5pEDfmv4CzRj8TjSO7jj269C76xq9slVts9Ikz/41WblbkwY29EDOSds93wtCgD
	4NHfpkJSOKyRNFqutx/TXVfBmiot6lefwzJyrYdSHkePU9/vOPWgngAk95edtr2SOeGGUnVzTgi
	tsJpqYrZnC/tXdijcu3lEQjK1vA2oaPLm3J68nglmuew0yClMmdtOkkrCj7lXERwAmslvaWUSCk
	5iAU0w3C9mWWfhV4tc+SuntJkQODaxyHB6f8OmNCvXS3TWbGyZZ7l/QnbUz2s1gN6ZrqYCrw1QS
	xKBSnbtfmPNQYg51Dx4zTnln+dXWj6AM2k/V7uCKk2loybUvaBKoLgtHimF+8YHFei7DlSnKo74
	+cOCdqvXv5vy7wNlsKxP7/fEp+/OmxBrhdCKUgRhdyP7yoSA/VcIIRyucEPXKLaTezDl0nFUHaX
	p72GTtpiJ030/xXU9mOwVT6hhe9tdXp8NGwp4yr2+RTFfz1WatYewOvwfmheIGeZ9mfwYOIag7M
	Nueq2+m1hO5tWzgQ=
X-Received: by 2002:a05:6000:4509:b0:4f1:7111:14f9 with SMTP id ffacd0b85a97d-4f1711115bfmr8279101f8f.2.1798659904138;
        Wed, 30 Dec 2026 11:45:04 -0800 (PST)
Received: from localhost (28.red-83-37-247.dynamicip.rima-tde.net. [83.37.247.28])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm76696823f8f.40.2026.12.30.11.45.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:45:03 -0800 (PST)
From: Xose Vazquez Perez <xose.vazquez@gmail.com>
To: 
Cc: Xose Vazquez Perez <xose.vazquez@gmail.com>,
	John Garry <john.garry@linux.dev>,
	Guixin Liu <kanie@linux.alibaba.com>,
	Daniel Wagner <wagi@monom.org>,
	Hannes Reinecke <hare@suse.de>,
	Martin Wilck <mwilck@suse.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Laurence Oberman <loberman@redhat.com>,
	Christophe Varoqui <christophe.varoqui@opensvc.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	SCSI-ML <linux-scsi@vger.kernel.org>,
	DM_DEVEL-ML <dm-devel@lists.linux.dev>
Subject: [PATCH] scsi: multipath: default I/O policy to queue-depth
Date: Wed, 30 Dec 2026 20:45:01 +0100
Message-ID: <20261230194502.365389-1-xose.vazquez@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Patchwork-Bot: notify
Content-Transfer-Encoding: 8bit

In SCSI SAN environments, NUMA affinity can be missing or uninformative
(NUMA_NO_NODE or virtualized HBAs) and keeps I/O anchored to a single
selected path per NUMA node rather than distributing load across multiple
paths on the same node, while fabric congestion and controller asymmetry
are also invisible to it.
While multipath-tools defaults to service-time, an equivalent in-tree
selector is still pending:
https://lore.kernel.org/linux-nvme/20261026111019.3724465-1-kanie@linux.alibaba.com/T/,
making queue-depth the closest practical default.

Cc: John Garry <john.garry@linux.dev>
Cc: Guixin Liu <kanie@linux.alibaba.com>
Cc: Daniel Wagner <wagi@monom.org>
Cc: Hannes Reinecke <hare@suse.de>
Cc: Martin Wilck <mwilck@suse.com>
Cc: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Laurence Oberman <loberman@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>
Cc: James E.J. Bottomley <James.Bottomley@HansenPartnership.com>
Cc: Martin K. Petersen <mkp@kernel.org>
Cc: SCSI-ML <linux-scsi@vger.kernel.org>
Cc: DM_DEVEL-ML <dm-devel@lists.linux.dev>
Signed-off-by: Xose Vazquez Perez <xose.vazquez@gmail.com>
---
 drivers/scsi/scsi_multipath.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/scsi_multipath.c b/drivers/scsi/scsi_multipath.c
index 58b0be88a952..dd84a8429ae0 100644
--- a/drivers/scsi/scsi_multipath.c
+++ b/drivers/scsi/scsi_multipath.c
@@ -61,7 +61,7 @@ static const struct kernel_param_ops multipath_param_ops = {
 module_param_cb(multipath, &multipath_param_ops, &scsi_multipath, 0444);
 MODULE_PARM_DESC(multipath, "turn on native multipath support, options: on, off, always");
 
-static enum mpath_iopolicy_e iopolicy = MPATH_IOPOLICY_NUMA;
+static enum mpath_iopolicy_e iopolicy = MPATH_IOPOLICY_QD;
 
 static int scsi_mpath_set_iopolicy_param(const char *val, const struct kernel_param *kp)
 {
@@ -76,7 +76,7 @@ static int scsi_mpath_get_iopolicy_param(char *buf, const struct kernel_param *k
 module_param_call(multipath_iopolicy, scsi_mpath_set_iopolicy_param,
 		scsi_mpath_get_iopolicy_param, &iopolicy, 0644);
 MODULE_PARM_DESC(multipath_iopolicy,
-	"Default multipath I/O policy; 'numa' (default), 'round-robin' or 'queue-depth'");
+	"Default multipath I/O policy; 'numa', 'round-robin' or 'queue-depth' (default)");
 
 static int scsi_mpath_unique_lun_id(struct scsi_device *sdev)
 {
-- 
2.98.0

