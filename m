Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437157;
	b=uu9z2OgYTv+UXwdk20W4jdW7fuYOtr+OD/lm6Y1L5Z/9oma781tkU4g4LwJXi62uIiyJ
	 iq8c5WWzrwukp1roDhPGAA1c1XKDtwjtPtAwz8S+ZxbhHoPv+0Sddn5LceXi1NRvY7Cqb
	 y5ktdopuwvsvhlbxYmxffB8Gbixfa3YVWv3cSl9TwICdV1Q1NuEOaBJi/jsWLahHdwMOu
	 65NHwKI64syxn/KKiGfEoBW57bamLfJSZ9Nia6LlHiYABW59xYEOHbSZCxFF+4CRpO0qW
	 5U122dwlsYuxk4oOeBhB7jb+hzK94SsaxpsIiTddJEgedC8IYApCoUsoeKyfMgj09rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RaTr3GIZzuR10Kx9bGDUzyoVWVM9g/y+Ys0iN//qhmM=;
	b=nWtdrVo9SmCZv0TnL8jiTLVOrnP+WVEJMNWKe4PqxXvIHVyqWYkPQNlJWYfgs7sMtj1T
	 OmA9LcRC1lp2VwwrF4Krzp/C1LT/R9PA1QQEWAjIkXRCuPrASn9cNnpqPwHPT56zKjFse
	 fS7ZzPwnMRSHfZx4u5pFRmHMzXMYiSPCHpyvNILBCw24hre5jkfAw436xbnIIuonxsCQb
	 R0d+U2nBMpcG8aewRUTEx3q6DccKV7KRy3PjyBnBuvJqNaP+yM7Qkl6oND7tnBKyc7VpQ
	 VQR8azH8hJeIkLB8+6u6vYRn7stBiGwa3SdI68esgKTcSKei490zrqbu7iHqMtkhPpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yk5N0IAG;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFBB606A33A
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 16:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCFBB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yk5N0IAG
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2066422c88.0
        for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 08:05:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437156; x=1798041956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RaTr3GIZzuR10Kx9bGDUzyoVWVM9g/y+Ys0iN//qhmM=;
        b=yk5N0IAGPfe7lA+6cvyvzDWKMN9YGCZEMBXB6AcXGXEjjkcRYn04anbx87kJr9PhXh
         GeC1Zj14qfGrkXREtlNe7Pol0ElKcFYWwkHIV+Zq0UQWY1RP1e+kKICIyzyPicDrDMsK
         UVVkMZ06xjuo3O/dfbpFq0/P2XwQzD9NSahSsTAJaymIC+f1efzON5dm0sL30mdln8+D
         f4mdonJVAT8E9Cih91DQcmr4x27UrpKmZDzPmMf2syTgV7+/Ra5x3hPINYRA3VsbvOsc
         uwd6udqtUbwOP2PnGhFeIMGVZugZTu7rV2BIpYEuHo9Zx0vEwQMDRyeaeKL8ImeLGzrw
         4lwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437156; x=1798041956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RaTr3GIZzuR10Kx9bGDUzyoVWVM9g/y+Ys0iN//qhmM=;
        b=2P+dmrbuL4SYEcHfMQN0INV1btFUTjodEs0iNPIA7IfXEAcWMQc1hNu53JyBADeRMJ
         obIsheAxkb4mCu3UrdgbGS/omqhYnh366jBCuuG3BAAdds1Zi+7Pmhjjp8j1DQyuOumw
         VgtN/8wDy3GMse+nw2HX7uwgAMXotch2ab8xBeSA68uY/Gg/AKXvJUOS3Zc3yuU3lBE0
         eJNTZ9VzoIxnFOh6diu74YNwjSbdROJIP2lrku8YrRFZ3ggc2EeqnghSS0rR+5v9qgBJ
         6VCXn/nrwMtMgFX8nmyBC7CZmsr+pvtJVA6eTlBmE4xK/GhJm5mpcHLbpcr9HEUqWKlL
         zPqQ==
X-Forwarded-Encrypted: i=1; AL+hErHxBV19qH/Z8+D653iG0OmX/UvqvaaZZBMZy/s1gH1WzpWZUSd/MqKYykxLF/hw+zWX62/Yw+GuGXHz@vger.kernel.org
X-Gm-Message-State: AB4q+uE4Id4HFZuyxIxuzVVpx0jiPKfMmBsEkqwVl3QvKv9qSJnkYzIF
	DWMh6kfNFZk9Zp2KMOFBwbzn8hapy3iW2GnJXVnQEe9SjFIbtqUz1kLU
X-Gm-Gg: AZFdTZcTHl2WbxtjZ06O7DbRmrc3NHKL+WWJrekNVKg0+yX0+XisE/sZdF8XMfjAAna
	Z16sUy01Vn3Zjhm75a7FlAeMKxNv6SOhyAA651uozLXsiUHqjwvBUn87v3NdWzFdzCA4opF60Wz
	9HgnI2l6DiSxQsetPDXuFH4WXirpBbxDsS8vnvICepjQ213g+z5r4Gtez3Gs7K1WfSbi5qsttlg
	GsfQBzpvVp7xuKnBZ92CvnEfn/iyFG6yLkWdmNn6qwT2T0Q7PX0wnzAbJ8oavdGxKaB6XjR7jrS
	sSAwmhnc3oGrDKEIOyL5QyYKyodiyaHj67K+cckCldUJ4G0uXXHeKJ3lWx6oYX6sTBkXDIpwjW7
	gt9SUZpGcKEkv8xYhiJFca4z7jd5IHhL2kcwuwbMQi6cbJl+LWeO83I6PLbBX9YDpxGoV9SXsRX
	Tlj4PnYYsVZLYh/QdbTP+W0A/56HneLQvenv3ftIlNkFd9qY+JW0fnUABHuVMZ5h8eW/op987bR
	JFhLTXx87uNHVxzjJEK/TldZLTOsqfS8XWuEJF94Znit+NaBiBteg6eE3f2qzfabKzuzRvdtDgb
	0CkwFDMEcJfACYSMo4+R8yJd2w0kLUYSV9iQ1yV/WAdfHo+35sn34g7YK1kLvjuhB8Keb/bHWH4
	hauk1vSEmMY/lCO7K1X0lfpNYwLWoBrkzsQo=
X-Received: by 2002:a05:7022:e88a:b0:1b5:709f:d57a with SMTP id a92af1059eb24-1b85aa4fb76mr3451680c88.31.1797437155818;
        Wed, 16 Dec 2026 08:05:55 -0800 (PST)
Received: from localhost.localdomain (host86.190-225-170.telecom.net.ar. [190.225.170.86])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm11572203c88.2.2026.12.16.08.05.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 08:05:55 -0800 (PST)
From: Paulneja <paulnejaoff@gmail.com>
To: mst@redhat.com,
	jasowangio@gmail.com,
	michael.christie@oracle.com,
	mkp@kernel.org
Cc: pbonzini@redhat.com,
	stefanha@redhat.com,
	eperezma@redhat.com,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	Paulneja <paulnejaoff@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] vhost-scsi: reject T10 PI segments that split a tuple
Date: Wed, 16 Dec 2026 13:05:32 -0300
Message-ID: <20261216160533.26497-2-paulnejaoff@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216160533.26497-1-paulnejaoff@gmail.com>
References: <20261216160533.26497-1-paulnejaoff@gmail.com>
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
tuple. A guest can pass a PI segment that splits a tuple, either through
its length or by crossing a page boundary, and make the host read or
write past the end of a scatterlist entry, or spin forever in the block
layer if the LUN sits on a disk with PI support.

Reject PI entries whose length is not a multiple of the tuple size. The
offset is not checked, so a guest that packs the PI right after the
request header with VIRTIO_F_ANY_LAYOUT keeps working as long as no
tuple crosses a page.

Unlike data, PI has no bounce buffer fallback, and returning -EINVAL
from vhost_scsi_mapal() makes vhost_scsi_handle_vq() drop the request
without completing the descriptor. Return -EIO instead, so the command
completes with VIRTIO_SCSI_S_BAD_TARGET.

Found with the help of an LLM. Reproduced, and the fix tested, under
QEMU/KVM with KASAN. Details are in the cover letter.

Fixes: 95e7c4341b8e ("vhost/scsi: Enable T10 PI IOV -> SGL memory mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Paulneja <paulnejaoff@gmail.com>
---
v2: Check only the length of each PI entry, so layouts allowed by
VIRTIO_F_ANY_LAYOUT that keep every tuple whole still work, and return
-EIO so the guest gets a response. Both points came from Sashiko's
review of v1. New subject, since the check is no longer about alignment.

Note for stable: before 7.4, the error label in vhost_scsi_map_to_sgl()
is named revert_iter_get_pages, so a backport to 6.18.y and 7.3.y needs
only that rename. Build tested that way on 6.18.68 and 7.3.9. On 6.12.y
both hunks need their context adjusted by hand.

 drivers/vhost/scsi.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff06a7..fdf932389a 100644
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
@@ -876,6 +877,12 @@ vhost_scsi_map_to_sgl(struct vhost_scsi_cmd *cmd,
 
 	while (bytes) {
 		n = min_t(unsigned int, PAGE_SIZE - offset, bytes);
+		/*
+		 * sbc_dif_generate()/sbc_dif_verify() expect every PI entry to
+		 * hold whole 8-byte tuples, so reject entries that split one.
+		 */
+		if (is_prot && (n & (sizeof(struct t10_pi_tuple) - 1)))
+			goto revert_iter_extract_pages;
 		/*
 		 * The block layer requires bios/requests to be a multiple of
 		 * 512 bytes, but Windows can send us vecs that are misaligned.
@@ -1070,7 +1077,11 @@ vhost_scsi_mapal(struct vhost_scsi *vs, struct vhost_scsi_cmd *cmd,
 			sg_free_table_chained(&cmd->prot_table,
 					      vs->inline_sg_cnt);
 			cmd->tvc_prot_sgl_count = 0;
-			return ret;
+			/*
+			 * PI has no bounce buffer fallback, so fail the command
+			 * with a response instead of dropping it.
+			 */
+			return ret == -EINVAL ? -EIO : ret;
 		}
 	}
 	sgl_count = vhost_scsi_calc_sgls(data_iter, data_bytes,
