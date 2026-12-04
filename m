Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393862;
	b=o2cCDoFPGB2bWH+NOw9pZ2LPoDiuBan7fUtIvIsW0ZGMXwwWVxU3fiWUo2LtRqJbbJul
	 2qakfhnfh86Esw9v6zVs4Th5SsYQUDk0oMbL0n9PAEwRXtt9BYYkBzNWvnC/qiqVso4gl
	 4Vs1LJj1UOCEAl2MaWjvvK9dy+t6fLHSpWW5hdTEgMEQM0bBYfpD8V7rhHZMqyLyfGBVQ
	 1vnhrct4X1ikhJ2CBl8qvV8+ROR5IWLAIX/esF0AxmXMXOAmWTThnK2R+owxkJ1Bkaok+
	 /2s8WcjmUVT6gYNJSpyka3iuiFo4q68Z6t0KD/gSLjPkSQ8jLh4pHAu/BlyB5r/MiwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393862;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oEVmShVfejqKaELXLNCq0bP6nxjCamvgOJL8Xotaxv4=;
	b=k+aguI/7/q0EtiJ4K5StI+NiGVU1GGa9fODrra5oPtrDhUG2ke3xHqLqaHGZ386jq/ne
	 JJFBb6utAU95DhRHXzJuEAp14HaN3ZaSsm/n5RH63k7pfzfV8gCylujeuZbdXKKKBlL0p
	 Ox+emK4N1dgHvTdaX3NEmQU0VAsJeGPV6IuuPLdzgLwslG9+Wdo4AFmimHx+9V/6+dwut
	 817CD/aEPyv2UNmyghlJOeN4o+TTVkhUVPUa9/113xA0hcdyMWbJNXo7RcdmhenyEiRyG
	 PkJmiiVGvgh5rwTg+54vHNcDz3mvTK/GcVA6uNCedVcdEIYpuxgCAL9Ri+r0oEPnGrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WE9pVyBg;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="TbNe2/zt";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDE0606A322
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 14:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EDE0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WE9pVyBg;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TbNe2/zt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796393861;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=oEVmShVfejqKaELXLNCq0bP6nxjCamvgOJL8Xotaxv4=;
	b=WE9pVyBgJtO+ciYE+lwtxPNhbTHj8y1cQU4GarfktJ7WPQSENKx3ovb7ylP20JGx539a7N
	vLkxyaUfXoHc3qGqsoMhxDAsSgFaZpoNjy7238La4twXLbVqGOYePb6kgqdTSZ6hD1itC/
	aMap2hMe3bShxF6qa3u64cFJzHVVTh0=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-126-Uaow4iNhNxSL3NHNgXgUog-1; Fri, 4 Dec 2026 14:17:38 +0000
X-MC-Unique: Uaow4iNhNxSL3NHNgXgUog-1
X-Mimecast-MFC-AGG-ID: Uaow4iNhNxSL3NHNgXgUog_1796393857
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb67b2c00cso13160925e9.1
        for <linux-scsi@vger.kernel.org>; Fri, 04 Dec 2026 06:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796393857; x=1796998657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oEVmShVfejqKaELXLNCq0bP6nxjCamvgOJL8Xotaxv4=;
        b=TbNe2/ztFbPQpVURj+SL6K6p/H69GGEw5vFD3I2dd5A1VT19apM7Be3LU0IYGOcCg7
         vle7h5DtY39Dn8igtdRgoo78qcEeqoUWM+voeJJJGVMKLgv4/vEijjZ5wdbsyLWLZomS
         55VQv7P50xq8ol5FL6gG1Bwl2JBhxW6YjWFI8LRs2n3l8ckp8wJ5824ysTFJwVimnNsk
         pDEatKEr1n4dGPqYLRGr63lTYFt9wElPbJKj5+VM+2cJgxDkCPwA/VknrFJDMaHlIGSr
         8kM+Nk0MkNmebZbTsczSTH3TBJV8R2Ggo45XIzQOk7EP3M2ShLkXM5eXeox4ZtuFUdeQ
         wCfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393857; x=1796998657;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oEVmShVfejqKaELXLNCq0bP6nxjCamvgOJL8Xotaxv4=;
        b=CXEVbBpRYyqIS0kWWGWO0ywyCiD94AoUTI5DyVBoKXsES1io8cfxDKl2UD+YPVE7Xg
         UywUt83HXeJU+lOXF69w6Fyf7V3tsYD/bsFvVwUpdlppu6clGGTgvTVnzuDVXLaII/Zv
         EJkfbwO+QI4xX10tZ+S+xg2FDGItjXWIMSC0Ss8WOq2rN8WRMVVSpvORxwDPbJdCMZF7
         6qszUVXp+0pfCV8La+3qNiRg0hnXA4EocP+MVMvQ3bCm9EiafbRe/fBd4Q1j4wPhFZNs
         FtXzzknu2Jp0d5fAqX+LOy7hiZt0UVNkUitP4gIUxIFC9rsboWEtkK6T3FOgUWMc7/Yp
         E1ew==
X-Forwarded-Encrypted: i=1; AL+hErHaBRchp3rig3Xjv0kQD2RalrSqLNcVbD0aUE4TEq8hn7dmL2b5s2EsTWEu4Q9jnb5l2Hc6WSQ0M4JK@vger.kernel.org
X-Gm-Message-State: APuU4Z90XQalpoPAUk0IBeBKr17sSsW8AuA11MueKL6RFWgoB1IzYtjf
	oPk/3PWjhzZtYGDzhywqTQe8GCjA+oLynY1d7IQ81V+Zq7au/cE2dK/lb0BsggMWCcuK11M6Xy+
	EnydBzgBBv0PId9ysyO9ffBuuBZ+3cAJOXgp5yOZ+CiC99mxxRe4FBdqnjpjg2Aw=
X-Gm-Gg: AZFdTZfRaOeYS1tcF/mrGj3ZoSHskArHv8OvPDAmPRA7vtLwJWlF18Y+ESPNHbQlR+l
	Op0kQx8q7sd+283/RqCKLoHi3L+Bepe4O9DZMK/fJOxVqKhFoc3jLITRsUi3AG+/g+HUDGx2XJN
	W6qA2PNbnP4kVgF+xI8H3ViPkzvQxHiBRhcmWpgKlgyWnDPRqNSHtHkwwvK+vlHGwfgwr806o82
	HBEs/f8IlBoKmZUS6ceTQn44LjmepBOKCoFQyCWhreUknR9lkDbFcX4IgkQq4xJH3OJCjrutxSq
	fvsiGIFCEltU3nJYV7D+EkLtoOTYziZ415iNWPI39NHxtyarqYVEFmj/dugGaS3CRY8LM51lBi9
	7cFF8RHqfVqMaLgVDXOAe58lPh0va41rK+KoEMb3NhHyo7ACJFU6AiQVuKJNlOMTv
X-Received: by 2002:a05:600c:1da5:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bbeb6edf23mr48778935e9.2.1796393857232;
        Fri, 04 Dec 2026 06:17:37 -0800 (PST)
X-Received: by 2002:a05:600c:1da5:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bbeb6edf23mr48778285e9.2.1796393856802;
        Fri, 04 Dec 2026 06:17:36 -0800 (PST)
Received: from trufa.redhat.corp (mx0.herbolt.com. [5.59.97.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a2f98sm170680465e9.9.2026.12.04.06.17.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:17:36 -0800 (PST)
From: Lukas Herbolt <lherbolt@redhat.com>
To: martin.petersen@oracle.com
Cc: target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	michael.christie@oracle.com
Subject: [PATCH] scsi: target: Keep Block Limits VPD page 64 bytes without atomic writes
Date: Fri,  4 Dec 2026 15:17:31 +0100
Message-ID: <20261204141731.1482104-1-lherbolt@redhat.com>
X-Mailer: git-send-email 2.56.0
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

Commit 710ad826e300 ("scsi: target: Report atomic values in INQUIRY")
changed the Block Limits VPD page (0xb0) length reported by LIO from
0x3c (64 bytes including the 4-byte header) to 40 (44 bytes total) when
thin provisioning is enabled and the backend does not support atomic
writes, which is always the case for fileio.

The SCSI disk driver only reads the thin provisioning fields of the
Block Limits VPD page when the page is at least 64 bytes long (see
sd_read_block_limits() in drivers/scsi/sd.c; this requirement dates
back to the original "buffer[3] == 0x3c" check added in 2011).  With a
44-byte page the MAXIMUM UNMAP LBA COUNT, MAXIMUM UNMAP BLOCK
DESCRIPTOR COUNT, OPTIMAL UNMAP GRANULARITY and MAXIMUM WRITE SAME
LENGTH fields are ignored by the initiator and sdkp->max_ws_blocks and
sdkp->max_unmap_blocks remain zero.

As a result, for LIO fileio LUNs (and iblock LUNs whose backing device
does not support atomic writes) the SCSI disk driver falls back to
SD_MAX_WS16_BLOCKS and advertises a discard limit of 4 GiB - 512 bytes
instead of the max_write_same_len-based limit of the target, so WRITE
SAME based discards larger than max_write_same_len fail with
TCM_INVALID_CDB_FIELD:

  WRITE_SAME sectors: 4097 exceeds max_write_same_len: 4096

Discards are also silently disabled for LUNs that only advertise
emulate_tpu, because sd_discard_mode() requires max_unmap_blocks to be
non-zero to select UNMAP mode.

Restore the pre-710ad826e300 behavior and keep declaring a 60-byte
(64 bytes total) page when thin provisioning is enabled, with the
atomic write fields left zero-filled.  The buffer is allocated with
kzalloc() in spc_emulate_inquiry(), so no explicit zeroing is needed.

Fixes: 710ad826e300 ("scsi: target: Report atomic values in INQUIRY")
Signed-off-by: Lukas Herbolt <lherbolt@redhat.com>
---
 drivers/target/target_core_spc.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/target/target_core_spc.c b/drivers/target/target_core_spc.c
index f20bc6ea019b..87ae50eed7bc 100644
--- a/drivers/target/target_core_spc.c
+++ b/drivers/target/target_core_spc.c
@@ -597,7 +597,15 @@ spc_emulate_evpd_b0(struct se_cmd *cmd, unsigned char *buf)
 	 */
 	put_unaligned_be64(dev->dev_attrib.max_write_same_len, &buf[36]);
 
-	put_unaligned_be16(40, &buf[2]);
+	/*
+	 * The thin provisioning fields end at byte 43, but the SCSI disk
+	 * driver only reads them if the page is at least 64 bytes long
+	 * (see sd_read_block_limits()). Keep declaring the full page
+	 * length including the (zeroed) atomic write fields when atomic
+	 * writes are not supported, as was done before atomic write
+	 * support was added.
+	 */
+	put_unaligned_be16(60, &buf[2]);
 
 try_atomic:
 	/*
-- 
2.56.0

