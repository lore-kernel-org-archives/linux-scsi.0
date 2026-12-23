Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012722;
	b=ToWTRQJqFMGdMm1XWlDDPk58FO+ePZ7noJ/mST8F/7pd5WGxfswLNPXWA4B9Elmm1mG4
	 +pCKctP7qIhkgS7B2AiI1QBltcPMBmYf2i5CPBrMq3kvVAw9vhiA3rmIYEoeZpztgy2rl
	 WAtYiNGMSbejeFjGbO9NEIpo40gd9kPTFwZlvdHyLI0oQ0+cWF2zzv0rdYyN9LrBswjlL
	 s6gQGdEA29DshSCi+5e8ctlMoOsVa4l9dmY/4gAeN2xYwJ9dfC2H6islu2J+XiMUuoHZp
	 AVTg0Q6FLJD3+zB4jozg5SKXnWUPlGKLZshE0fAWvLh/BVQ6ZBG8v7k2NNLcbhDxL6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=X8fAoOGa2CPXiSB0FJPzQvvN7+AbrnZwjXu1Dkzrsa4=;
	b=2DTkhj+HlLQechqQgNok41S2cFZBGiKMDYcikOQRMMMmNvC3HzTpyrTR7yr76zPlhwWM
	 WBZZQ/P0InJKHxMWM0NEtYTjicRzdEXizwkfgj2cC4nEdtX6JO2NJUJx37mfABwIXSeAM
	 WJg790kvhalU8MWixiVfhNpIVBz3WBR0hLd8lMgwyVx6eFI6SI4+jR1/0IXLdfuLUcho5
	 nFlOiT3LzDweY3NW8G0TZ4sdDD8xc0SwmBuawA+iQEhz+1zrtVcCQ2kDCT8axRS59BmgM
	 BczQVtPEaaBoOEvKzbSf7XpLcBdQWR+Ys7F2/GdK06YMtn4XKpyGXJoZxjraseGpOxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v/AzipYm";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC7E5606A333
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 07:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC7E5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v/AzipYm
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38a3a7cb097so3119280eec.0
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 23:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012721; x=1798617521; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X8fAoOGa2CPXiSB0FJPzQvvN7+AbrnZwjXu1Dkzrsa4=;
        b=v/AzipYmL7yBh1u+mNUO5bNQ+jX5AjEF/Htz7zEuGFg+lzVTDydph8iCY4ImRqhu2c
         5E+QUBaAl6Z3OKgYvpD5oL60grxe+9DxErTr50NDXBsZC9Cv1o4lvyDDcSXKexoJ3IWb
         iwbV6xIyFD0p4d0yYk2WgOgKspxUhWVjhzECJqtL4Hefa3SNhn1H3TlNkaZz6sc2ReoD
         loUpns8KqscXjM0v3o6XzPdwSZAiJpj0Ne2irhOCP/hEHMELpBxQ03wl5iRfsYDvew5V
         lD82YMfGeBR0Qoq0ePfQNtelAWVNak9xSluopydGYn2DMyxfF5eHdO5tA7JJIZipKVZ2
         6Txg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012721; x=1798617521;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X8fAoOGa2CPXiSB0FJPzQvvN7+AbrnZwjXu1Dkzrsa4=;
        b=ncLsyzuAqaimwtJcMrnqW/9nsM/c9IYArrEjnmPiEC/CnV8GacheCfPxoEKdf5NiMi
         pGvfcoItSHuRzFmK6FQfT5UmAiGm4evpaaqgbFnDWPdbIBfnTYylqkr2aeHM0Ys+SZOU
         lIl0/y1SiW50oga3AT+GGs0WAIPUThG11WKapxtfz21CoZDGy38KnpqtOJ0lyagdem7h
         ACPuQhO36rSJnECCmasyHDqeUPjbbGZyGsb63vj09QW51mDhZPjgR6JBd+h8ax0r7h4p
         y+BuUR4WbDPcRZ76Iv1xQmU+kuCVTERe3zP1+8LksSJHHW/lq7x8GcigXkZFXGYE3UJ6
         prFQ==
X-Gm-Message-State: AB4q+uFpOM8S6KMrj+XrRAXc1LJV5VERp1fJHAr4hvY4Gv221nYK7dPY
	tFMNxt+pcdKeu5u3igYyJoGmGjIdPXO7M7P8dKIxGpPNbg2wSrkLlG1D
X-Gm-Gg: AZFdTZcxC7N+p895WeOz4Q/kE8k1WcE+Fk+LLhYJLd69mspnGcTdoDndBmHMQP8oZgQ
	KJJJYxC1cDQtPwgKPARigPKYrzzCbHjwLYku89iN64ySt6fh9vn4+QnNhknUdbitcGceZmAv2LP
	eEce7RGqsLwmjgrMOAJRvkfQr8nHnOgm0G5uU9YTCoQJi+vY19hsfm2XsGDq6HUsgAlgYUzJV5t
	9hZ9JbPElJ7mWIDEGguNyS0qsxlafv/NJiB2jiCEDpVjZHvEbDnFWo0EmPFW8VPUoauZQUMDPLp
	XhqAT3caVFnamYWXBFVV8QqqfH2tadBxUE8+p917Xn/xnxFxwDvO8BUMliI3hpMfH3zhdkcNpTF
	tNsVoWcEz1WVinGzYLUTBrA6ao6tBChFrOfI465824bOPTPxnp6QEYK+uscqX2dRHbxlUNZNRLr
	sJaUQy2CaTLLXy8onWHQK+GJmdvXG15dBji74EyCZ0oRFm3NdKcywml929UlM1vIQEw2dsLO2p5
	NjHGmx6T96fq5EAKdWBqG+6fQSwNS+pt2Zrs6RXyG3Yn4DF89ewutau/ToAOnG3I7T/91NnxTZ3
	yqFVYQiJJOQiyxuOtex1iA2hEcwo/PnOFKSmRLBFhprBR3wzywQCN6ITRA4i9A==
X-Received: by 2002:a05:693c:a79e:20b0:38a:cc6f:fbdc with SMTP id 5a478bee46e88-38b2794c362mr4440954eec.26.1798012720826;
        Tue, 22 Dec 2026 23:58:40 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366864sm39351613eec.21.2026.12.22.23.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:58:40 -0800 (PST)
Subject: [PATCH] scsi: ips: Free the flash buffer in ips_free()
From: Alex Guo <alexguo1023@gmail.com>
To: Adaptec OEM Raid Solutions <aacraid@microsemi.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:58:35 +0000
Message-ID: <179801271593.3143763.9819992114217726352@gmail.com>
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
init path, frees all the other DMA buffers but never calls
ips_free_flash_copperhead(). If the adapter is removed or the module is
unloaded in the middle of a flash update, the coherent buffer is leaked.
When the buffer is the global ips_FlashData, the ips_FlashDataInUse bit
also stays set.

Call ips_free_flash_copperhead() from ips_free(). It handles both the
dma_alloc_coherent() buffer and the global one, and does nothing when no
update is in progress.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    ips_flash_copperhead() (ips.c:1667) allocates ha->flash_data and returns IPS_SUCCESS_IMM
    at line 1699 for non-final packets. Release only happens in ips_free_flash_copperhead()
    (callers at 1680, 1742, 1759, 1996). ips_free() (ips.c:4195) never calls it, so removal
    or unload during a multi-packet flash (or a failed flash left pending) leaks the buffer.
    Trigger needs a privileged flash ioctl followed by removal, hence rare.
    
    Similar fixes:
    - f305a7b6ca21 scsi: mpi3mr: Fix throttle_groups memory leak (missing release of a driver buffer in the free path)
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/scsi/ips.c.

 drivers/scsi/ips.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/scsi/ips.c b/drivers/scsi/ips.c
index c7d6c5aae340..dbaf6af362a2 100644
--- a/drivers/scsi/ips.c
+++ b/drivers/scsi/ips.c
@@ -4237,6 +4237,7 @@ ips_free(ips_ha_t * ha)
 			ha->ioctl_len = 0;
 		}
 		ips_deallocatescbs(ha, ha->max_cmds);
+		ips_free_flash_copperhead(ha);
 
 		/* free memory mapped (if applicable) */
 		if (ha->mem_ptr) {
-- 
2.43.0

