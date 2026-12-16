Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401489;
	b=g1kAHSMY1p+NYyx7caNobbFKa1EfRRuspJBhvFI2G7MAFx6dTCw2WU5y1TY72Bfc+mNu
	 GPktW6GsQlA+mqjOpcHEKfAMJJfR+kyLk1WiACgwSRyFj2+hsyZGw05xJUqhwzOiXmd0Y
	 W7jvY5MQfTjlxrjQa/d98j8tRRb/0VBzCK1X706tbq8PfTJQyETUV5zAjximxW6GRysMq
	 vHB7mI1dGlPUTEQiGK3JC3Tuy0BZeIXr4fM+636b8xXFCHodyXH+Sz4yZibNwvF+7i3Wk
	 ll50w1fLK1FYNMfpQMFxsrhNOUsB0xECcLBwxyL5Qp+NQWOzF4p11Z/O8ScxlrJp8ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8cl/eZZipiZgBo3rEZmWiwa5FrYodwcLmXwW83Az+KA=;
	b=NsRyh8+vBa+pZ68Emp6mhfRecn23bBc4clZv2gR+yy/EGdm5XdEutoyYdhRdZg7OrNp7
	 pL9oHBY3KMc1PIqSFUwjrnRj16J1Dw2BWlVcM4P5/hzv0WcM3pvuIzdtrya44OssNm0lK
	 ksbFFpQ8JwG7VOx+nfAvLmjpYm48NWASj05dP1RiQnfBwVWPev0VU/Emv6TJGTTPA4uaA
	 tNv8v4I24v/74wU4qHFyY0EjFUF0OjjiUBiV/6GEP2yYMYoSUMwtnMniZgwGza/rKxWfi
	 uStNe9jmmW6TInoasMXpdJowhxgyVjNzjjEH7qD+AIKTW6HWWwWhx+OJM4EDXPXXvRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRWDqmki;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5672606A321
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 06:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5672606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRWDqmki
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1555636c88.1
        for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 22:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401488; x=1798006288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8cl/eZZipiZgBo3rEZmWiwa5FrYodwcLmXwW83Az+KA=;
        b=PRWDqmkiMXYeUjdG8SPMfgQrtjwDFDeLZNpEoKSVPLlwtJZxejX+5aWG636F0WzJUs
         H9jVRo0kvV9HjOhRRrqbUua6SmYvsZSwZnzIpOkm1q1QGdOXvFSfD03+CR4LDYxbjMWB
         0rIKRS9K/3m/Vl+6lC+MULFOw/JCZ5yWeibQwUN7ix7Ybl8LzKVOnEFcaotfwUbgjonf
         7yaboQvi2lzYwdrDUWKyaPpbG0GRGTgfvcC4IeN4FaSDbUEw0uNh7hwLYT+tb4z6tZfo
         tGzsx3cWljvFBrGTBiQeP3LLV8dRgD4gCySbbqxiKKnqAa7gzyRIC4iMsydjLYKGiaHj
         kCiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401488; x=1798006288;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8cl/eZZipiZgBo3rEZmWiwa5FrYodwcLmXwW83Az+KA=;
        b=mrUpJJc7WjWwa1JwRtzjijcMr0uXNJCJcPncPLvmlTSYwYav0erThKbML4MHRuVxxZ
         CWf9Auy2OUHXtWJ1iiS98FqvZFuRSPINjuniyorM4uXHov89KHW64THLhI7/982fmX/H
         YXtcQq56pV1BPT9KLDkwmcDc6Z2blUpLWokWJEzvfVE9KA3F056PEmz2ZSbnemtqJAXT
         G1tRtUeNrmOkCBpWoi79dm8tFk5UF4oZ2tphUZRlre0Ohezl4WcxDclIr79RkaJ9W0qo
         5wPw06C0idlQPeFO4cWStjHXBqaVtvFFUMMVCi49YSMLEnrT8VOYZxykRVAXvWjfG4YL
         MNhg==
X-Forwarded-Encrypted: i=1; AL+hErGFm7v5sCDTthEhmxsclCz4oPQwTssnEQ1p3duoWmO+fM/1SfveQjeX36hPNtxtBI281kYo5bBSHPrb@vger.kernel.org
X-Gm-Message-State: AB4q+uHOVwJQJshTEwA+jv+g/ppYTvdY68stMN1VuBKZaFF/Db0SYAHl
	4PX/WAS7JSCrFlyqoAvN0IPq92BH9okQWxqipsiOIbEN+zulnL9GBxgXuJ8FRaGJt58iMA==
X-Gm-Gg: AZFdTZdRgV73ckvLwUAQIMaIdNP2/9bcyeDitlrSSr9u0JqTH/Clyisl0pkmqnRvSE4
	+AaF1IuVs63zIMeA073e6I6Tp5A59Q/GEnhm4cTx+A4O4jnQ8SfJcKcJKbHJdgFPk+sr4/RkZLF
	hk6R2CBi8V2qXt0DhrUpmuwAkfK/faUN6fRwpjs5njkWy5SpUUrnlmkhDMVVZfnCslrNNUd+xN7
	Yh82S5IjbqxWJkoL8ny2Fz/AOunD9PIyLPnRcAxMyJQqaPL7ZaWE4+miPm/ziKXZ6Bx2sSVpz4J
	CO1I831hdswjaVEerfBW33wDjx9F94G9sQReisiWdrTUxagRtIIJBhNp3xHXrh0srU0N3/UVyfh
	0ODssNo6mzTJV3OJkq7PZZmoZ4wn7B7s5lX5kJ6a6kBmJInjdAX3FKTDsOfQjeglHNZvTMJsp88
	6tIzyo88WvFX1hRPYDaz2d0NPaHmz++IPdwcnIx7NkvYcRZd/CQUodgizPNNQZTa9VWXHKqJU1O
	LJDj0FnqmHOtHUQwadq3hkUPCeQ/avBYPlXfGxpYY+KqbjxrD1AZqmtrrkh1NlzUZHd5BwJmj2z
	tWPB9bVpA4k35ZV29SNEG4VJlrMiyN/A64i3lSCTtgtXS8FnrzRg9J8pkAIG5xpDNvxwNJstxz1
	8TD2k7w==
X-Received: by 2002:a05:7022:295:10b0:1b2:366a:e7d1 with SMTP id a92af1059eb24-1b8eee7be5emr1107636c88.32.1797401487735;
        Tue, 15 Dec 2026 22:11:27 -0800 (PST)
Received: from Nidara (host86.190-225-170.telecom.net.ar. [190.225.170.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm8669802c88.9.2026.12.15.22.11.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:11:27 -0800 (PST)
From: Paulneja <paulnejaoff@gmail.com>
To: mst@redhat.com,
	Jason Wang <jasowangio@gmail.com>,
	Mike Christie <michael.christie@oracle.com>,
	mkp@kernel.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	Paulneja <paulnejaoff@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] vhost-scsi: reject misaligned T10 PI segments
Date: Wed, 16 Dec 2026 03:11:02 -0300
Message-ID: <20261216061103.2950294-2-paulnejaoff@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216061103.2950294-1-paulnejaoff@gmail.com>
References: <20261216061103.2950294-1-paulnejaoff@gmail.com>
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

With VIRTIO_SCSI_F_T10_PI negotiated, the guest supplies the PI buffer
and vhost_scsi_map_to_sgl() maps it into the protection scatterlist as
is. The alignment check there only covers data segments.

sbc_dif_generate() and sbc_dif_verify() walk that scatterlist in tuples
of 8 bytes and assume each entry holds whole tuples, and the block layer
integrity code does not handle a PI payload that ends in the middle of a
tuple. A guest can pass a PI segment whose offset or length is not a
multiple of 8 and make the host read or write past the end of a
scatterlist entry, or spin forever in the block layer if the LUN sits on
a disk with PI support.

Reject PI segments whose offset or length is not a multiple of the tuple
size. Valid PI, made of whole tuples at aligned addresses, is not
affected.

Found with the help of an LLM. Reproduced, and the fix tested, under
QEMU/KVM with KASAN. Details are in the cover letter.

Fixes: 95e7c4341b8e ("vhost/scsi: Enable T10 PI IOV -> SGL memory mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Paulneja <paulnejaoff@gmail.com>
---
Note for stable: before 7.4, the error label in vhost_scsi_map_to_sgl()
is named revert_iter_get_pages, so a backport needs only that rename.
Tested that way on 7.3.8. On 6.12.y the hunk also needs its context
adjusted by hand.

 drivers/vhost/scsi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a..9c756a6ea 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -28,6 +28,7 @@
 #include <linux/blk_types.h>
 #include <linux/bio.h>
 #include <linux/unaligned.h>
+#include <linux/t10-pi.h>
 #include <scsi/scsi_common.h>
 #include <scsi/scsi_proto.h>
 #include <target/target_core_base.h>
@@ -876,6 +877,13 @@ vhost_scsi_map_to_sgl(struct vhost_scsi_cmd *cmd,
 
 	while (bytes) {
 		n = min_t(unsigned int, PAGE_SIZE - offset, bytes);
+		/*
+		 * sbc_dif_generate()/sbc_dif_verify() expect every PI entry to
+		 * hold whole 8-byte tuples, so reject segments that split one.
+		 */
+		if (is_prot &&
+		    ((offset | n) & (sizeof(struct t10_pi_tuple) - 1)))
+			goto revert_iter_extract_pages;
 		/*
 		 * The block layer requires bios/requests to be a multiple of
 		 * 512 bytes, but Windows can send us vecs that are misaligned.
