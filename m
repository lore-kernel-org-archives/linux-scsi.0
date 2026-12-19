Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721753;
	b=xHF5J0d5sPRgdft9+hcafQjaMjHvQ2KQFiiPRG3tzweFtYEAjmWmgFEDAOboP6rf5RE3
	 0fDjpdI1ektoJAUKXX/v98oxy+RNGv00poouNg12ZX4aj9iuD6on8jgjdfYGVnOl/aCsv
	 BYHLmiLAKD+ZUnCZkjDIkYGOjrhCRew4LAQNxIqj+QsY9jFWBwz1ImqEj39rKntbcuG5r
	 dL5MXkO9GGNL/1Ngo7zXLSmItWidsYt6GQrkjGcDZpF/5J8KphmokoFaZe4gQZg70escB
	 v5Hr6PL0AheGryiAKhx4KvE5IOLal0wFGyO11+SIkaFX3MxFb0YAP++g3fKGpviYqqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q/51rRAJD2ITC9py3ycpkaz98KgMIYgppAnYlLhh7Mw=;
	b=RJEkiFptLcE6stENXqU8+HtyiMx3DJqLiVkcZXQZL5n5ANewo1YsZ8npjV4lYu0Ky9W5
	 DZ79HJlLRiW+ftbxIb0lS/F13u4LTo8awbg6btv1DPCCvhDXlu4/LTAi+1634sa54Y81p
	 QhEELt2VIHp2803ORLidWzxDXdpklwOH0IwyozeSy13yhzPXyC2Bxgar6kKLxU+I9cFL+
	 iT2g5a5gDmthfOEn5i2pbJaGKKEGzskewyZ04gEjyBew024Eq7nV0wbd/HQ3m3c8Xht1T
	 +XzbfRbVPc7s9xZSOumxQ4BO1jXzPYM6suMoKoKHedBQTl/3Uq4kGYFucv783l3ED4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WkydVtrs;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC3E606A334
	for <linux-scsi@vger.kernel.org>; Sat, 19 Dec 2026 23:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BC3E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WkydVtrs
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67da564d9f2so2701985d50.1
        for <linux-scsi@vger.kernel.org>; Sat, 19 Dec 2026 15:09:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797721752; x=1798326552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q/51rRAJD2ITC9py3ycpkaz98KgMIYgppAnYlLhh7Mw=;
        b=WkydVtrskULoRKlE4iZHjBxilxfWlqISY8njVhOyuB72wpZycO+GWSScFxzJSEu76k
         8fp7P2x6J47pAx6muA/ZYto7Q08U3U2Q+78nPjvv2pzVi176FWQ33hZ46akMLL5zCByu
         TKGMz4WlkbPRGKlF4gOo3BDNeGR4fTl15oX+I7/eyTbNJ/IMQDpXCNo5b3etFzD2RbkR
         EHRG8Aex+iFmHbDptde9wAtXMxpPTY4P1uIEqMczM0pFm0ytn9WIJEfNRNxhtVNEiXBW
         j90UutjPVDrXRm9qHuInC8gtAOTtMZrG4IBlzSoP+RLv7V2rmAXYPQ2/Sv/WTONz6uwR
         Al/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797721752; x=1798326552;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q/51rRAJD2ITC9py3ycpkaz98KgMIYgppAnYlLhh7Mw=;
        b=e9+gz3BnxTt2mN7EAeKk6QnFy972VQBSUpFwxgdJt8yzwjvDBVSMp7gapYdQm6/WQI
         cYuHud2MPlR3H7MIXb7BTtFxca+b/f3xcZBOFvq+P+cU00VZYLXcYDyuONtqwBb1vWPX
         pUJ6F54LBPSoOuNSYnOyybAj/KOFkJAcpVdfrv+XznYjBFBTcM8faKTDLtadbbnW8Ged
         wPF0IpayJvLgdq57U4/HP/zGtOGiRD+uDJklkVseBmI/FA4Se6DzLnxewtZr2XRj+eGq
         huFMagHLpo9WBxjGzI9E+lb37KtR4TSIqazm7RYxoBLnA3u3cWyM20sTrPErmhsvZdpT
         nZbg==
X-Forwarded-Encrypted: i=1; AL+hErFlcYf0JKZ+FhdizMZWSKS71ocGm7px51L2C/VINLnZQqmW55rzJwOtbGKGKWgobUxyfab/MzZtwf/m@vger.kernel.org
X-Gm-Message-State: AB4q+uF7Tn5jZrmwl5iCKp68+IzeemdrUCjhkSLt8QIRYwiaG/IRoBXf
	vP1NJqTsyWXQhalAeHTyE1lHbbqi35/D9IZ2Gj18MPwF6v6cI83e56n2
X-Gm-Gg: AZFdTZdPx4cnM/dBCKfDga4iBjHD2YJpvTUT3B8ArBgjSLwTNSb/LFETblA+JaYdRcU
	n/jmK7P2B7FE8NlzCAyOL5w0BoyeGohXMEE0o8LLDtULafOHZtlzWeJ1T9JsFgnBYvrt4WfHm8Q
	qfrbgFaYO6vWIkle8rPB+iUP/398auiZuWVItDwg/JJvoePbeqwXigFG0NKyluBQdwfbSEmbWQu
	pEwTnNvti15PXaA1lA41e+5hqBCerPSdr7f8LJ+rV/uFev3t5RGi7jjJhVcBN9rUMn6WJH1QQOQ
	DdOe8ZgwvDJdif+OjTPtWAvxYHdK6gYQp6wHo8eLLjSIXG6GPmCXIxxoKSpGvAUrSqlgOl5NBcR
	OfHi3URKMJOkJrkuc835cbv6oTVkQaZ1Biwz7NJTkgha7yNJ95uwWhDjzfxRASpdu/gF0skRjgw
	QP27SN563bNJLud9z5qhsOF1cKllhe6H1bZw6+OwaGRMDyhNMdGZV5QJHjFnSBpFJZfxuxJoYWr
	rkb3LdvmhCKOhytYZWEK2wWS8B+6LejgYLqdFbAq7W2HpJ3P+vWKKYF9wewXBfXwW3bcD2cKdiB
	1e9qJnZ2Ai+2nZxp7Xt9dNk1rjXfSR1Ei3rq9pLII9LxjLJ+ZwvgeOR+ylp64ZT+G6Rl
X-Received: by 2002:a05:690e:1202:b0:67c:11c9:2d10 with SMTP id 956f58d0204a3-681d9e7003emr1117755d50.89.1797721752071;
        Sat, 19 Dec 2026 15:09:12 -0800 (PST)
Received: from LinuxMachine.tail28ac97.ts.net ([2600:1700:42df:781f::1005])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94bdc0bsm1069388d50.13.2026.12.19.15.09.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 15:09:11 -0800 (PST)
From: Frank Vladmir MacBride III <frankvmacbride@gmail.com>
To: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>
Cc: linux-ide@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	John Garry <john.garry@linux.dev>,
	Jason Yan <yanaijie@huawei.com>,
	Mikael Pettersson <mikpelinux@gmail.com>,
	Tejun Heo <tj@kernel.org>,
	Frank Vladmir MacBride III <frankvmacbride@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ata: libata: move ATA_FLAG_SAS_HOST out of driver-reserved bits
Date: Sat, 19 Dec 2026 18:08:45 -0500
Message-ID: <20261219230845.568664-1-frankvmacbride@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Bits 24 to 31 of ap->flags are reserved for flags that are private to
the low-level drivers, but ATA_FLAG_SAS_HOST, which marks the ports
that libsas creates, is defined as bit 24. Three drivers use that bit
for a flag of their own:

  sata_sil24    SIL24_FLAG_PCIX_IRQ_WOC  SiI3124 in PCI-X mode
  sata_promise  PDC_FLAG_GEN_II          second generation controllers
  sata_svw      K2_FLAG_SATA_8_PORTS     8-port controllers

libata therefore treats the ports of these controllers as SAS ports
instead of regular ATA ports.

Move ATA_FLAG_SAS_HOST to bit 3, which has been unused since commit
3696df309971 ("libata: remove ATA_FLAG_MMIO"), and leave the driver
flags where they are. libsas sets the flag and libata tests it by name
only, so nothing changes for SAS ports.

The collision was found with an LLM-based coding assistant (Claude
Code).

Fixes: 5067c0469c64 ("ata: Add a new flag to destinguish sas controller")
Fixes: 4f1a22ee7b57 ("libata: Improve ATA queued command allocation")
Cc: stable@vger.kernel.org
Reviewed-by: John Garry <john.garry@linux.dev>
Signed-off-by: Frank Vladmir MacBride III <frankvmacbride@gmail.com>
---

Notes:
    Changes in v2:
    - Shortened the commit message as Damien asked. No change to the code.
    - Added John's Reviewed-by.
    
    Thank you both for the quick review.
    
    Understood. I erred on the side of detail because it is a one-line
    change to a shared header; the full description stays in v1 for anyone
    who wants it.
    
    v1, which has the description of the failure (NCQ tag collisions and no
    hotplug on sata_sil24 with SiI3726 port multipliers), the test results
    and how the coding assistant was used:
    https://lore.kernel.org/linux-ide/20261219034111.2047470-1-frankvmacbride@gmail.com/

 include/linux/libata.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/libata.h b/include/linux/libata.h
index f2fd0899c195..14ded0369f12 100644
--- a/include/linux/libata.h
+++ b/include/linux/libata.h
@@ -229,6 +229,7 @@ enum {
 					    /* (doesn't imply presence) */
 	ATA_FLAG_SATA		= (1 << 1),
 	ATA_FLAG_NO_LPM		= (1 << 2), /* host not happy with LPM */
+	ATA_FLAG_SAS_HOST	= (1 << 3), /* SAS host */
 	ATA_FLAG_NO_LOG_PAGE	= (1 << 5), /* do not issue log page read */
 	ATA_FLAG_NO_ATAPI	= (1 << 6), /* No ATAPI support */
 	ATA_FLAG_PIO_DMA	= (1 << 7), /* PIO cmds via DMA */
@@ -251,7 +252,6 @@ enum {
 	ATA_FLAG_SW_ACTIVITY	= (1 << 22), /* driver supports sw activity
 					      * led */
 	ATA_FLAG_NO_DIPM	= (1 << 23), /* host not happy with DIPM */
-	ATA_FLAG_SAS_HOST	= (1 << 24), /* SAS host */
 
 	/* bits 24:31 of ap->flags are reserved for LLD specific flags */
 

base-commit: 83264369f1ff6e6ae52d2fe3e9dda6d34a003b5d
-- 
2.53.0

