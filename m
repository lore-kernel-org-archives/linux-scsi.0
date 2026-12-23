Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013077;
	b=0bu5vR7r/QRBsCAxsMub8wlj6qcoLch70sQWQc/5QAAio2dR7oam1t52TangahxcOuLS
	 hSvp2e4iA4HYFNjXsJSyqYkCjJ79HPBl7lQbtARgpRihXHsBrXV+2m96F9H6Vy2AoxAHw
	 W6tzHEOwXDdLcmh/RkfiEFgZTd00R/8VYkYXCu8fckBrJbR/sTp4KvEh1+Bdc7igPlu+U
	 wh9Bh0/WAKnIEfgv33Ld6OM2rDkd/IlZs1RaSun/qZljffYUVLVRLxW6XcQVKlWKTMqe6
	 U/KCtkRqiGs8VG97ft47FJ2jhyhXKxE8LGQsSWiwX4AB8sFTjva0stx6hFd09+VQSMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=PXDGfoe7zLGy3c3KuqnFq7g8EOeZ801EfTVzV1eM/YY=;
	b=MqyAkvMbkX2n5MSbqQ9LWq0W9ivZKp0TzM4hSlBImr5UiCBbcCT1a7dUFO/Ek8Kj3imD
	 BOE0we761h4xOCEcFRNdfwNro3i6xVglf2EaoXGzHn83o4nvp0ju89Aj5+dwWh9MNrddc
	 nNu8px8Tei81C/qHnVUk4E85XAsz8hx2XpWy2DkwIJf2FyJB4LtFp8P8jW8nzQzjCCi1J
	 OY6GjBuRUEXqQU4u+l2AyRrHu7DstKuU4bLpTiV4TgTzhBG/FgULEvfdV1Y9X8lF9JQEU
	 /5V1n34pyQ1YadPwrRmRF1t/2qf6hHRHBZKmoluuyjlkXsGJI76CIUlGK1sOEXPhyyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mPjAvOWV;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3328B606A333
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 08:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3328B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mPjAvOWV
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a3a7cb097so3126747eec.0
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 00:04:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013076; x=1798617876; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PXDGfoe7zLGy3c3KuqnFq7g8EOeZ801EfTVzV1eM/YY=;
        b=mPjAvOWV9e09P17UlygmF/eG41b3w3ub96zW2VWdQFOK+u2PxASnmc+cNUVQoQQ33d
         y/apCdM4C5fErQHIG2/PeH0s3izLEb+ME63ckrkf41rZdwURAdrZEi6iNNxGUfDy4j64
         Rg7lQPjwrbeCPmU+woaQkIIMJNqn/4zlghM3Fm2SpgxBRSoDTQ8rovmHvZ7ZqxP9fylH
         J8xZtEFKHs58cIcO7Ug5QIHLzbqyMOZ0MQREMuc7hwjzE/NzMG0nDASK8/vpA0l0g5bh
         5qdCaN2uquxt4sUTMoZdDJrpglAiDbjlNOFFsjwW2TwmWUqXlTbZt4FB+8zEHSB0tlWN
         fU6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013076; x=1798617876;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PXDGfoe7zLGy3c3KuqnFq7g8EOeZ801EfTVzV1eM/YY=;
        b=TXQLJXAFIZQY1mQwXBGkIDzczNfQSTX9494VEHar/lKjKxG9GNGW7fWasfgekwlk4v
         Fhnnfcf3H1IGiJV0rV9KRI5zrAjcQE2JVzX+lVde14i0myft+XmJDeihwGsHdxvTh6su
         8gOV370yOCA2gF1p9w+Hd5gkkYMoIy/n54jaa0K4ISSDLeOj7ADxdsl+bUvQLRlAu+Yq
         uz0jK3pmZtTPfVHottEexPwtNXM1Q17WASTZmJGmYtozNZu37Ffk9CjKBFvaJMlxxJbY
         6E7zdWezjtqmCbcGWXyZqfqo8Ex+7quI8b8zqSZGhcJkcu2guFXnrIV9Vs4lvWq78g9M
         adKg==
X-Gm-Message-State: AB4q+uE5ncyuWb89Fu97H6oj9cuccufv6vSTLlvH2vIC/5e3hJ13ohlj
	0vPPceE/iTELEIIurk4KE/ITwTqbh0fsC2nPsoiS4itdES9mOTE/HlbtH5EU1g==
X-Gm-Gg: AZFdTZc/vpc9buzWgGD5YEzbJznpgm8wbSAjPIK7lyvmgptpsum7OBxd87SWb0WlENd
	WFh3GFmetWSZN1tjp7SzqJPB5T5lFYo/DzQGTFX5D7jUfwmcYQr1EKv9kts7JbwlW5Cxndq5C4s
	qBgVvL/C4Z66wCr90b0tQq4ZZEDEz/g/L2asmt/YFUEbhwonN4EGhNh85+QiYY1qQ+M/Y19VJUh
	GpOq+MwsfB3PzYlqq2F7mrumfPrhadmac7inxsZRm0EW3PI/wfFFxhnSq/stHtRDXoICFXh2W9F
	xZSzV8lL2h1ggHyb8LQzlzovt3IF+quTdvrZJwjYgK9YI8HtEakhHE0blin6MiQFjfGyWQSEYLp
	PuxSLCYHlyywV7LwHnlbtGnHb7Xz4qnVIH6FrBOxQceXLuMO9xuWpUqjIlMPewMTVj/AAzu5WVA
	RnQcMQrhz8xTUPOrUCQBnmgemjIaBqdERzkaZf2o8ByTB23bBeJ3OJcMzAd4ZOlN7mUkRUHMx0L
	1CrtMpTRuLEwXWBS8941Yk9SoXxrywX0lSm9UOLtmZ2aX/vDRBUWlS9R/ymh4U/cLhI9QhQDWmv
	S+QgEB1VVWDmWA9FyPz1rTAu6rHMvyVBBBM6Xi1FEoS6KrxM0hJwzBUfeZwDrg==
X-Received: by 2002:a05:7300:80d5:b0:376:19bd:2af9 with SMTP id 5a478bee46e88-38b2787ba68mr6584227eec.5.1798013076076;
        Wed, 23 Dec 2026 00:04:36 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm1757085eec.28.2026.12.23.00.04.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:04:35 -0800 (PST)
Subject: [PATCH] scsi: esas2r: Free the firmware buffer in
 esas2r_kill_adapter()
From: Alex Guo <alexguo1023@gmail.com>
To: Bradley Grove <linuxdrivers@attotech.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 08:04:31 +0000
Message-ID: <179801307160.3150435.1906067656989953342@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

allocate_fw_buffers() in esas2r_ioctl.c allocates a coherent DMA buffer
in a->firmware.data when a firmware upload or download starts. The
buffer is freed by free_fw_buffers() only when the transfer completes or
the next transfer starts. If a user writes only part of an image, or
stops reading early, the buffer stays allocated, and the comment in
esas2r_write_fw() already notes this.

esas2r_kill_adapter() frees the other DMA buffers of the adapter
(ioctl buffer, vda_buffer, fs_api_buffer, uncached area) but not
a->firmware.data. If the adapter is unbound or the module is unloaded
after a partial firmware transfer, the buffer (up to 1 MB) is leaked.

Free a->firmware.data in esas2r_kill_adapter(), next to the other DMA
buffers, using the same call as free_fw_buffers().

Fixes: 26780d9e12ed ("[SCSI] esas2r: ATTO Technology ExpressSAS 6G SAS/SATA RAID Adapter Driver")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Similar fixes:
    - f305a7b6ca21 scsi: mpi3mr: Fix throttle_groups memory leak (missing release in the free path)
     
    Build: Compile-tested with x86_64 allmodconfig: drivers/scsi/esas2r/esas2r_init.c.

 drivers/scsi/esas2r/esas2r_init.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/scsi/esas2r/esas2r_init.c b/drivers/scsi/esas2r/esas2r_init.c
index 0a35f1953768..7f9299d246ae 100644
--- a/drivers/scsi/esas2r/esas2r_init.c
+++ b/drivers/scsi/esas2r/esas2r_init.c
@@ -571,6 +571,13 @@ void esas2r_kill_adapter(int i)
 					  (dma_addr_t)a->ppfs_api_buffer);
 			a->fs_api_buffer = NULL;
 		}
+		if (a->firmware.data) {
+			dma_free_coherent(&a->pcid->dev,
+					  (size_t)a->firmware.orig_len,
+					  a->firmware.data,
+					  (dma_addr_t)a->firmware.phys);
+			a->firmware.data = NULL;
+		}
 
 		kfree(a->local_atto_ioctl);
 		a->local_atto_ioctl = NULL;
-- 
2.43.0

