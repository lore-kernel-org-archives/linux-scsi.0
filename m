Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028403;
	b=m09rkcfhl75apsX9pGi1+lBFxXqt8fhGYM/+M/GquCDRChoHdmuhZs3aGWGBwc4AIpA+
	 p/eOsksf6ZAJuG9F72Y0pntBCTdOvETud50KIR0ifcPNEM7dg9QFF4qHCLUABESWLk/7x
	 KIj0U2M/Vo1NvK5VOcalxeugZJbR22GptTtala7b0qxx+n617XhqkJb1jLq44WXUxA2+W
	 RgWHZxYA6eSBFRs576ftirsT466i4ossArXgiOwDskSEqFT3BpaJ8NKoBkRae4N+2i/LP
	 fSskg7e9sHABHJias8SjAr/sD2nJW2qF4EZB9QHBHqUh2HPv+7PzS5l/KwI2oDEst9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=simMJHc6xjxkYJ/dyIIx1ndMnt+9OQtHTd1nYnHNVW0=;
	b=xT1L+2Cug0eZuCTsTGauKacwxqYAZekwcxNdWKxi+vD4ebqEROZVc9TMSjy7/P/VUV3K
	 zC/Jyeu89Ecf+WKrXTbrCfwOBbTwhcypSe8GCHnhdqk8BByup+UpF8Ma3Te049UUqeeLc
	 6oPzSmA+Pu6V42CYu4f046e7pGuuGROCJbBCJ6n86w6T+ZiqIlgs0tTc0rroTwEp+MA5n
	 aD10GyCvdzDF6n890/HGckLMngbH7xaqsW2UCtOSN8D2nHL0Hf/xv3bIuRqRJJllx2Px+
	 pvDgHbpF8on7VWH199HDtxNP2RbDXQp6S7Xv5CGX7RXMbCHSDityX4oKxvKoridpOmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SK9UP9+6;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3512606A333
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 12:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3512606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SK9UP9+6
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38ab8092b33so2889284eec.1
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 04:20:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798028402; x=1798633202; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=simMJHc6xjxkYJ/dyIIx1ndMnt+9OQtHTd1nYnHNVW0=;
        b=SK9UP9+6guFo6jMNZo4ggN/8ax3z7+XxKISO2AC1aBFNjn7stB4FUok6zH8wKa3mqO
         QhisHaRLdTeSkr4jbgooDwaVOVJCopJq0bwqmf3BeACs3W/5il3tJCbOBQ0UAyenofwl
         ry+md8ZE505CGMoIF+EEIBwrju6iEF8mXYIjZ5c8I/6UdwHel6N7Lkv7/t/aO8UW846p
         DixDmHPNnfKhnvQbDLi5jYNILTOTgwYp3WwKLrxG0NTWGiv7OUFPz5t7NuMPokYjOWi+
         eoJMrw89KGO0AE6BGtJrZrOX9ma7qZ86mESTPrLpPs5FaLV53yAhuVybL+mV/BzXRegt
         n7vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028402; x=1798633202;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=simMJHc6xjxkYJ/dyIIx1ndMnt+9OQtHTd1nYnHNVW0=;
        b=aXGu7eomRdL4RhfcSv6d20h1olqSlHBqpWdnaYjaUzafaDUOoQcT9O6QPiCmgRhSWc
         ThOoRXoECzYaGgwqwPiQDZdntKdW23kuVQ5a+yWE0mQuWRwmOsCI1CZnsN62netsNdmv
         FjKwhcOhbV3dATp7dBshM61I4Egma+zPx1c/faoQ9lBYL6wLVo1iDKXBY3p9KB9VVaz0
         K9Y47Y7LQYVZW0c/CwDZaL6my/7UC+DOVHy+OTgVg99tXOcQwC5Gt3MmHlEaGJ8/+DUc
         9FRX066s98g/oSu38wQ1M90IdbyfpeGCy0g2TH89a22c3+Ei29JEj1umrHQvrfUewZqV
         Sfkg==
X-Gm-Message-State: AB4q+uHLM7tTZSAHj7p8LAFHmv0RytKmKPgs5kxDycXkJVRq+5f9dbW5
	zpRmaE/0p8rh7jI6sQ9L2LHuBmdjSJFVNHDgDxoqoWN1dxWs6a33aeqA
X-Gm-Gg: AZFdTZd76groUnIKECpX2IPtn/JMtfgrHXyJsQ7Kv9g3410qkYI1YSnhY2LfYC1+q6l
	J1q/0+gQ4jdkTuv3GBg42PuSvt5WqObSCj5T7pwRueGx6NJ43HZZ3swCGpMtzPV7ubRRgsS4Gpv
	Wga9cigCKnqcF58ITTZC08AG4xEYuWUbCz/D4adfxsmDWGKD7WbpizEiheaVGcaEKsAY2bn5zXY
	ozHh+5QTa+vKJA5wdJToGKAw/loMcKOligL0B1MD5z8t1VByCdR3P6I90rQYu1evbruYuyErJxb
	ufDgtuiLIxOCBmhRrlTmRd5+xiFwjANC53pN2HgtCHTlQ+9z+iiYOw0KpuRF5P9HAdQwqcUll4l
	I2E9tbm1wpbccnfjYvv5Cm+RlN/SQijhZZV2v0mWHzkYyjj4K5PJ4C8waMeefuhbV56iBuNgJPX
	2GFc3+mZV1rGvVetbAODdstWB7xzGusKgcihKc/iR90CGvqwBN5BJJUvFyqIVgLma2DMjIskSU+
	2yus23H2vJhCw9uJobaSXGIpnzaIeWY/igGFn2+kH2unJP/5CMuf09FxgdaMGs8WTRD+fKn28Iq
	qvJA7Q1amg3X2gNk08owAThljoPidxCOKQTla+VFy8AKsQsJCnGzVmpYOgk42Q==
X-Received: by 2002:a05:701a:8152:10b0:1b6:aa23:a37c with SMTP id a92af1059eb24-1c9b3738800mr5294249c88.3.1798028401845;
        Wed, 23 Dec 2026 04:20:01 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm41440440c88.7.2026.12.23.04.20.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:20:01 -0800 (PST)
Subject: [PATCH v2] scsi: ips: Free the flash buffer in ips_free()
From: Alex Guo <alexguo1023@gmail.com>
To: Adaptec OEM Raid Solutions <aacraid@microsemi.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 12:19:56 +0000
Message-ID: <179802839656.3380996.9499700944248531156@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

ips_flash_copperhead() allocates ha->flash_data with
dma_alloc_coherent() when the first packet of a firmware or BIOS update
arrives. For a multi-packet update it returns with the buffer still held
and releases it only on the last packet or on an error, through
ips_free_flash_copperhead().

ips_free(), the common teardown used by ips_release() and the failed
init path, frees the other DMA buffers but never calls
ips_free_flash_copperhead(). If the adapter is removed or the module is
unloaded in the middle of a flash update, the coherent buffer is leaked.
When the buffer is the global ips_FlashData, the ips_FlashDataInUse bit
also stays set.

Call ips_free_flash_copperhead() from ips_free(). It can now run with no
flash buffer allocated, so return early in that case. Otherwise it would
take the ips_FlashData branch when both pointers are NULL.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Return early from ips_free_flash_copperhead() when there is no flash
      buffer, so that NULL does not match an unset ips_FlashData (Sashiko
      review).
    - v1: https://lore.kernel.org/r/179801271593.3143763.9819992114217726352@gmail.com
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/ips.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/ips.c b/drivers/scsi/ips.c
index c7d6c5aae340..63b8b063af90 100644
--- a/drivers/scsi/ips.c
+++ b/drivers/scsi/ips.c
@@ -1862,9 +1862,12 @@ ips_flash_firmware(ips_ha_t * ha, ips_passthru_t * pt, ips_scb_t * scb)
 static void
 ips_free_flash_copperhead(ips_ha_t * ha)
 {
+	if (!ha->flash_data)
+		return;
+
 	if (ha->flash_data == ips_FlashData)
 		test_and_clear_bit(0, &ips_FlashDataInUse);
-	else if (ha->flash_data)
+	else
 		dma_free_coherent(&ha->pcidev->dev, ha->flash_len,
 				  ha->flash_data, ha->flash_busaddr);
 	ha->flash_data = NULL;
@@ -4237,6 +4240,7 @@ ips_free(ips_ha_t * ha)
 			ha->ioctl_len = 0;
 		}
 		ips_deallocatescbs(ha, ha->max_cmds);
+		ips_free_flash_copperhead(ha);
 
 		/* free memory mapped (if applicable) */
 		if (ha->mem_ptr) {
-- 
2.43.0

