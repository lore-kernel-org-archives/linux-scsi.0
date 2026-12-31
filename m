Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798753415;
	b=YNloQYcgL+DgBcDyzEl7G7r95oXXeFHUJGCss+z3U8PDBuuBtdRqS0EPYpfMIQEFCIJr
	 2fwN6mpQwqPuCWbGtj8eGLf5Pcvv0oLhZhIWoVf6YwBoLBnWqIAuL+QcTYmt7etbfEEuF
	 BQpGQUUluIU+4yAM5R0xEnTBtsHJ0jXB2X7C9p0kTglZO2uTD4EfLUWVslKMiEVdOMLMK
	 Y9ZRnddmWaBSVpCXCMqGK4M1KYHUp+hBGIwDyoWaWPMamo9w4Kc/RaAGMIKVDGCFKX406
	 DPtjlNCpMbfRCZ02hUX8blKOw228VlLVkHXVspjf4Do/Vgq2vahkVnXhVUByZtT+VKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wEs0UNFGDx/C87x+lNB6rcNSYnFeCYRCehPJPh5qRs8=;
	b=guOiUDPrDbetUi7B/8ofG+Z1rCgsDowKhAFt+TD0qezG6j0KyHgFCbUK1BZiIDthIx/g
	 YFXFL2XQbj9+Y/VHEl0dcnFOSjOZO8vUc4UAR1u20xvptAdPFn8RD3SY23ga83VI9HLSq
	 F5OSxEoJTkoBMGdg/oaVz6wFjzTyloSmZvpdXiqVgoctorNCxjZFlPxIRjUDUmi2e4JiC
	 jQ1C3zCEsM7X5St4HYmPOlrJW6yIBzFqX0cxKcR5erBp0WE57vU8FP5wXLpdyvhtrj8cK
	 agIys+aUbzbDtWYUiw1UnKk0y4+LlSOJaVAyqYPW8x/Snc8IlNUB8tnaIoY5207/lgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGIz7nRt;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45CF4606A31F
	for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 21:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45CF4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGIz7nRt
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94c649bfee7so624577285a.0
        for <linux-scsi@vger.kernel.org>; Thu, 31 Dec 2026 13:43:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798753414; x=1799358214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wEs0UNFGDx/C87x+lNB6rcNSYnFeCYRCehPJPh5qRs8=;
        b=EGIz7nRtAvuNnblxaGjtqllwyqH4EPYyV6AJxW0hIqnHywlxcL0e+s+8DgS3Tiu+HF
         IWl6iOwXIiH52Kdl9Fk90mubwQZu3lmwDGFaDrtgH6CvsNMEUv7sCQj9rzpIQ6foawSv
         OaDFARprN0Fakmk2GkwxzI73bbYldDZTmawFQcMQKOE0kp6NMNiK3mIf8Hr9FAnvKcYL
         LhSGvbvFgw+iZPSSTBB31vGvI4eX8fHK6LMwpMDr0s8SQwO4tRv6i3l5qN43wtmf0GZQ
         a/zjmG6kjT5I+Up0hKRgGPcJa2ak4J188PdkDUB+Dlb6qVpI7yoAFlzkBsgiKjm6jzWv
         BP3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798753414; x=1799358214;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wEs0UNFGDx/C87x+lNB6rcNSYnFeCYRCehPJPh5qRs8=;
        b=HzQKWnQzU3A8SnKfIMxBDHAasboXXsHPbD3UW6YccxucG4Nm8zdLjn8J2rYZKsElMS
         Lkq4RpsX6SiWdnmF8VffIcDs+JUGQXT6I3db0PDZa9IJ1h/wtebWDeyWkTjbikakvH39
         DZRDY4vD3QsC6R8WpBI5OUgvyQ57V6A8aFaD5qTmXdgBee+DUD6BIU0kybfq1j0xiv0t
         NufNvzaACcs+qknnH+66oMOQklMR6lPdA4X3lAn+X63k/7B1TjMm5m2UbwsX5zsbNLMG
         D+t6OqZUKbNmhcTtAclcq52K7QpUrglyqfiZDt3wclrNknfCcOB+Az8d/rgqZccmZo7E
         CKFw==
X-Gm-Message-State: AB4q+uHE8P8AKjQpLr5kVEQOHHwekhlJIZurutbLXKGQsXeOajWZxOAm
	av/nAwJ6ndze9lF64aOsaGnVY7bMHFJJVv6S9RHR4WzBh5PkduxXOoXDQ7vB
X-Gm-Gg: AZFdTZcjITG6LliidJoe328sKIqgBYkRycLIvNLfmrMbMEEdUXq6vIwOg1tLyPcFjnH
	kaqfMBVTwjoA90pV91P+E3mhP/HS1ql3wg+GnZwZt5VUwzuAVIApo0pjMRf9eld1lZHz+/yZYlI
	yBCAxtJAlaBUBFdYuhM3XhvB30aMYQZ/IlSZfMpX9aecAyj2lojaPB7WL9BX1eXi0sJ0Pkyj85R
	bGY6kb4xCgyZy9wSScWb8oIq1k8s17Gjrt6S3DchtK9YBv13+84tnto3DRdk+fFHUlNUSOAQDVl
	exaOnIKKOu6w/E8qggB+dgxHzOTsKsahIa3mWjZgAi4ltUHwYtJ29JlZG5UzIH8ZvTdc3+WviQm
	C1P6fJA+KqDMkVumfodF5/HBDuH12+QJDTC0auWgTVJsvSFfbHFTauFU5yFm8dTgO0YXkb8YvwI
	lTbtg5GHF0/i/879ztDdW9RC/0PMFZgu5Zj8RRuDAz7LIFVdIW6XQS6qcv9hM9py5pJ0Kv3BLC2
	ptZUFc3EHKO4En7P73wfvgfJ0XOXJnkoxjUGl1fnnvKuQqV1P7+rjMWfedMwFP+hFZEjLKIwTyt
	+AYLfiUJHtNoQvu0UtuEt8VezOKn7a8AkQAGSEL/mXDh+gGilJmcY3aNA8Tzyvc56miKn7mmKae
	+3ZdYfjWd1/nJ5pg8ofn14DhHIg9RiATlLHl9iw6BoAYxSuG3NCGFY/6uoeBDEaQ0OeL3NcUp/d
	nkNYheAyautA7I5EXpuvX+pVitzo9PpvzbGZdmCZ8+HEaoYLzfv/LeynCVMw5vD/3lV5liJnZFV
	CriIawHLOu6hzvqVfhU3uV5zSgI0g==
X-Received: by 2002:a05:620a:298b:b0:944:3c5:ffd8 with SMTP id af79cd13be357-9562d937e89mr5752637285a.35.1798753414146;
        Thu, 31 Dec 2026 13:43:34 -0800 (PST)
Received: from gentoo ([98.10.102.237])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953486285aesm2712573285a.28.2026.12.31.13.43.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:43:33 -0800 (PST)
From: Matthew Whitehead <tedheadster@gmail.com>
To: linux-scsi@vger.kernel.org
Cc: James.Bottomley@hansenpartnership.com,
	mkp@kernel.org,
	loberman@redhat.com,
	Matthew Whitehead <tedheadster@gmail.com>
Subject: [PATCH] scsi: g_NCR5380: Use appropriate iounmap() or ioport_unmap() calls when releasing resources.
Date: Thu, 31 Dec 2026 16:43:26 -0500
Message-ID: <20261231214326.12237-1-tedheadster@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The g_NCR5380 module has two choices when allocating an iomem resource:
ioremap() and ioport_map(). The iomem resource has to be deallocated
using the matching functions: iounmap() and ioport_unmap(), respectively.

Presently it always calls iounmap() when it should call ioport_unmap()
in some instances.

A 'modprobe -r g_NCR5380' tested on an NCR 53C400A results in the message
"WARNING: arch/x86/mm/ioremap.c:460 at iounmap+0xb0/0x100, CPU#3: modprobe/1097"

Amend the code to match the function pairs ioremap()/iounmap and
ioport_map()/ioport_unmap().

Signed-off-by: Matthew Whitehead <tedheadster@gmail.com>

---
 drivers/scsi/g_NCR5380.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/g_NCR5380.c b/drivers/scsi/g_NCR5380.c
index 41731a7304dd..75e63eef7140 100644
--- a/drivers/scsi/g_NCR5380.c
+++ b/drivers/scsi/g_NCR5380.c
@@ -455,7 +455,10 @@ static int generic_NCR5380_init_one(const struct scsi_host_template *tpnt,
 out_unregister:
 	scsi_host_put(instance);
 out_unmap:
-	iounmap(iomem);
+	if (is_pmio)
+		ioport_unmap(iomem);
+	else
+		iounmap(iomem);
 out_release:
 	if (is_pmio)
 		release_region(base, region_size);
@@ -477,11 +480,13 @@ static void generic_NCR5380_release_resources(struct Scsi_Host *instance)
 		free_irq(instance->irq, instance);
 	NCR5380_exit(instance);
 	scsi_host_put(instance);
-	iounmap(iomem);
-	if (io_port)
+	if (io_port) {
+		ioport_unmap(iomem);
 		release_region(io_port, region_size);
-	else
+	} else {
+		iounmap(iomem);
 		release_mem_region(base, region_size);
+	}
 }
 
 /* wait_for_53c80_access - wait for 53C80 registers to become accessible
-- 
2.56.1

