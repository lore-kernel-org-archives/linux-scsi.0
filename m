Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028217;
	b=LHLIizvOPj5YVJeo3L3rmwU3qZvk/iaQwvZS8l9FYxsm66uc3eUBNM/HHtymoPlzExW9
	 w7pkxhYlIsAwqcUo8rG2OH7lgiwZlfq0PUzQx8t/dur/ESGLpBluIxTbMZ4GrUiV61qZS
	 BJZBrPuwS3dtnUI+ttN6FdVOvqJHKVM9Kgzl0uwBLcA5scRIDJwcliYiikvaGOz6NEf7x
	 wlnnx8ubg2uYe6EMgPc5N2bso8feb5WxM/f4+4YOi8mKK7luoszq5xAC4YDPdzygF8FH+
	 3VsXqHiNyv7zktsSNqhn057WSU+VcNoWDmrxAiHuC0u8S+XcymQEZ/vlGvFPGGlNW7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=SHUYTWMLV4ViSnjU+/Z5Kp6UXv0EWAHOe3tIrNN62uA=;
	b=jmormyYz7aLSmOVOm/SUsoloADH1luJ6NK7vXvH8/1vLqYUruwi/Fuis+RYx34N+BMjU
	 5FbSc5ry8NmpDgkg0Az2tTS/3csyiwMHPsGDmNhJf4ODAajbMnH/QtK9PT2PADpzrbjw7
	 pRSYsnFIaG6xiJUxMJ5IUFg7qNZJTr6zPyNQMqNPkUEdF+WgYu+DLM0dvMxxgbSV5tCrz
	 A5dqdxU5VZ/nZrSEdrYqt8sRISsz0VcxCx7RG4QPH6LicyDvFuWbB5nHesylHhtIsYuJL
	 DnI1h+jJ4qEODzobwPIIhKV2vKkwgPk/GvlriXfwpmmC/W+Rk9qDWAFCjBf3Fwr0pXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NocGe9pB;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D74E1606A33F
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 12:16:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D74E1606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NocGe9pB
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b877050391so1012051a91.0
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 04:16:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798028216; x=1798633016; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SHUYTWMLV4ViSnjU+/Z5Kp6UXv0EWAHOe3tIrNN62uA=;
        b=NocGe9pB1FJ2fsTLdG6pPZUlA0q00SsMJ+vbbvK/wy/rif1jHL9MUKfUc8pAU9Pklb
         O3vSL2TABPyhE1xaG7OhO9urJgPkVrnWvRYDUS1EX69zuV4tPZuCNd9K4P0u3x51At7y
         GmYQ2wPXGmpd5ww5KGDLyPtoAFzOj+8imy4gGww0qh5VgD3IWTH9KFJcjE2YrNsRklmC
         4toypnrvdsDMgkgdn4rLiHOEVowk/vTPVF7A4qJJtb2feR7q1tuqyY1WqWHoCf9BWSKw
         Ej/Sn7ASB5C1wbxekMQA+fsD0cean+JokVJXdVA/uFCRVR9aMU5kqgRGs0Op84TAlqYP
         y1Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028216; x=1798633016;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SHUYTWMLV4ViSnjU+/Z5Kp6UXv0EWAHOe3tIrNN62uA=;
        b=sYrgGRhw2LBiC+PO7B+9TegARHVKeY7ImxqtACIzIZVEeeDHvLVcFyv3EOE3RxSZKm
         c9lauMcYrsz1JgNPsPsy8qResI1Na8aHMBpqH7uZPsd5Ci9NR00kz1fQ258de4UQmgvm
         MDt6wevGNjh3rsMCpohoe3rYZQJA8Hl6QOyrFYGfaT03oVFH2AigPJmS1QRmDqtUnxGl
         J+/SZGDvJduj5g9UqPax+rb+lmgTsIMG25pfMFCgu4Ktjaes9GxseUE2BDxz5WNDiqqj
         9OwupWvkwTWyzU3j9Ib5f0HpKKYH8NrVfZ745zvhS2h+fqEMCRYWdPJcBfGXUwHNEt1Q
         j6Uw==
X-Gm-Message-State: AB4q+uG4B7LhqUXX50XJF4cjDpllCtW5+nT3nGaKhtRpaHeYGiNmVkjn
	Iz+RvtGpOHIblI4pfWxfL1qAvOUiml2EX1gCNM/96oLmd1IIOIMo4E7Q
X-Gm-Gg: AZFdTZcfJ4Ub4Sj1WChGli7QeId7POeFCB35yZj9VH+XirHw4X4wQps+5hdb71z31ZD
	UHx7iEO1+Oo89EbxfzoGwVioFQxqpNsm8H/WVwZouZ40wqgjpexUrv+f7wD55Xq/7pNkTBMtdfq
	sSHCzKQZfgFEeVpyMCdamgXvBnzMG17aqh7TzJM52JqcO7WrSJ6MDkHQ70ur/O0ACDJx7oR2FLV
	mx44dESatlkpJtNXbX7/i4S8X+t6sduHUbRpPS04xaxOAxi/U5fGSynlLskFaTOj0P//ag7/3k1
	bTkuUhhG5dXjxSB/T1JQ8eqYZYGXMmWbuDRpMN8EbvCf+CHId6Qe3x+aRNEgdJHNDljzIafb/TA
	o4/t0Y9Tlc5XVCOlApco1spYFOoR849NmAhuESlZdYdLdHeD2wb5xPU5jpRRa+nGMgkDqtxrDBP
	5fQMs4WgWP5RkCWqCiFJZbqZsXtBHWynWfDC8+OC/rebSnQ0CK+CyEgY6H3avQ2W6LUEMc3Z3ba
	2rBgNeVThjivvFLfsZFNBMm1LGA/CBSWFkxSfBhv74Z2OyYAP44vTF4maYGnh71fNtUxTmC9VWu
	zDUNJoBSlBDoVFHPS49NZdoITAadUijXXk0OXygSwmzOINpwe/ymnS+Cd7Khfg==
X-Received: by 2002:a17:90b:314d:b0:3b8:84a7:d71a with SMTP id 98e67ed59e1d1-3bbbb4424d6mr2889115a91.15.1798028216001;
        Wed, 23 Dec 2026 04:16:56 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm16869836a91.14.2026.12.23.04.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:16:55 -0800 (PST)
Subject: [PATCH v2] scsi: esas2r: Free the firmware buffer in
 esas2r_kill_adapter()
From: Alex Guo <alexguo1023@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 12:16:51 +0000
Message-ID: <179802821124.3369736.18416661069806693501@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

allocate_fw_buffers() allocates a coherent DMA buffer in
a->firmware.data when a firmware upload or download starts. The buffer
is freed only when the transfer completes or the next transfer starts. If
a user writes only part of an image, or stops reading early, the buffer
stays allocated.

esas2r_kill_adapter() frees the other DMA buffers of the adapter but not
a->firmware.data. If the adapter is unbound or the module is unloaded
after a partial firmware transfer, the buffer is leaked.

Free it in esas2r_kill_adapter() after scsi_remove_host(). By then the
sysfs files have been removed, the adapter is no longer in
esas2r_adapters[], and its SCSI devices are gone. Make free_fw_buffers()
available outside esas2r_ioctl.c for this, and add the driver prefix to
its name.

Fixes: 26780d9e12ed ("[SCSI] esas2r: ATTO Technology ExpressSAS 6G SAS/SATA RAID Adapter Driver")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Free the buffer after scsi_remove_host() instead of before the adapter
      is taken out of esas2r_adapters[] (Sashiko review).
    - Reuse free_fw_buffers() instead of open-coding it (Sashiko review).
    - v1: https://lore.kernel.org/r/179801307160.3150435.1906067656989953342@gmail.com
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/esas2r/esas2r.h       | 1 +
 drivers/scsi/esas2r/esas2r_init.c  | 3 +++
 drivers/scsi/esas2r/esas2r_ioctl.c | 8 ++++----
 3 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/esas2r/esas2r.h b/drivers/scsi/esas2r/esas2r.h
index a763edd05fe4..d06e5ad426aa 100644
--- a/drivers/scsi/esas2r/esas2r.h
+++ b/drivers/scsi/esas2r/esas2r.h
@@ -986,6 +986,7 @@ int esas2r_init_adapter(struct Scsi_Host *host, struct pci_dev *pcid,
 int esas2r_read_fw(struct esas2r_adapter *a, char *buf, long off, int count);
 int esas2r_write_fw(struct esas2r_adapter *a, const char *buf, long off,
 		    int count);
+void esas2r_free_fw_buffers(struct esas2r_adapter *a);
 int esas2r_read_vda(struct esas2r_adapter *a, char *buf, long off, int count);
 int esas2r_write_vda(struct esas2r_adapter *a, const char *buf, long off,
 		     int count);
diff --git a/drivers/scsi/esas2r/esas2r_init.c b/drivers/scsi/esas2r/esas2r_init.c
index 0a35f1953768..09f477dfe924 100644
--- a/drivers/scsi/esas2r/esas2r_init.c
+++ b/drivers/scsi/esas2r/esas2r_init.c
@@ -630,6 +630,9 @@ void esas2r_kill_adapter(int i)
 
 			scsi_remove_host(a->host);
 
+			/* The sysfs files and SCSI devices are gone by now */
+			esas2r_free_fw_buffers(a);
+
 			esas2r_log_dev(ESAS2R_LOG_INFO,
 				       &(a->host->shost_gendev),
 				       "scsi_host_put() called");
diff --git a/drivers/scsi/esas2r/esas2r_ioctl.c b/drivers/scsi/esas2r/esas2r_ioctl.c
index 3f7c1d131ec3..d3715fa0a171 100644
--- a/drivers/scsi/esas2r/esas2r_ioctl.c
+++ b/drivers/scsi/esas2r/esas2r_ioctl.c
@@ -1525,7 +1525,7 @@ int esas2r_ioctl(struct scsi_device *sd, unsigned int cmd, void __user *arg)
 	return esas2r_ioctl_handler(sd->host->hostdata, cmd, arg);
 }
 
-static void free_fw_buffers(struct esas2r_adapter *a)
+void esas2r_free_fw_buffers(struct esas2r_adapter *a)
 {
 	if (a->firmware.data) {
 		dma_free_coherent(&a->pcid->dev,
@@ -1539,7 +1539,7 @@ static void free_fw_buffers(struct esas2r_adapter *a)
 
 static int allocate_fw_buffers(struct esas2r_adapter *a, u32 length)
 {
-	free_fw_buffers(a);
+	esas2r_free_fw_buffers(a);
 
 	a->firmware.orig_len = length;
 
@@ -1634,7 +1634,7 @@ int esas2r_read_fw(struct esas2r_adapter *a, char *buf, long off, int count)
 		if (length <= off + count) {
 			esas2r_debug("esas2r_read_fw: freeing buffer!");
 
-			free_fw_buffers(a);
+			esas2r_free_fw_buffers(a);
 		}
 
 		return count;
@@ -1790,7 +1790,7 @@ int esas2r_write_fw(struct esas2r_adapter *a, const char *buf, long off,
 			 * that writes a shorter buffer than it claims, and the
 			 * copyin fails.
 			 */
-			free_fw_buffers(a);
+			esas2r_free_fw_buffers(a);
 		}
 	}
 
-- 
2.43.0

