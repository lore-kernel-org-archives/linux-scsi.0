Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044906;
	b=uADIFDq0WzFTAQNjtN1axcpt9ddpLe3Pw1AE/g94GoUZuq4px49RCsZcM5nc7TdO9JB1
	 7ZNEBY4dV4SWkneKNtP7Z05DCCNgh49j8oA4PT9ccANjU1aGavKixdSW1l7wnYG/IXq4e
	 XElG9qMdlRQCmb4EKaw+tPVWUlk+XpFN8D6IgbUfWnUTbdP0WQX3sCYcFItXPZZo4uxdG
	 pvrhQI7QU0YRY2hq6d+HrTVI+V5DSc434+eee1ztlQpR2CdCKOjyYEOm4xKnsPbBTu7Jm
	 pujS+i1amqVIFnKMvKoEcfsvlrCh6Wvd8d+sLhtaP9Pj1cCg21wOMwCxGWthXg89MxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044906;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1vJ/nt3Td25XPqIvWiD3kApFXRx5NVLFKlzcb65mSSE=;
	b=i1zMBjQPUn67LeYL/ToPL4XjyWCA6zxNe7he7IOkxL09A/huXCqDT8XbuX7ubjZwldrk
	 MAtYFiMFFbdvcP8Y6GF2UKokXbUtUcPjWVx5RJTkpY3mK9GSKFk6IareyGT1mzu8EMCNS
	 TmxUU53cDe9+GySfRtnDRBNnhmNIDbjJxx+LYfSFz+mg0MKtvBjBT6wQcUUlIz0Is0b6R
	 dvrafrJaqVTaxvB7POIa1vmJ7FRpLJdU30PIA9UhmUKxqcbcY5RcEVTR3JUZs3IDjyify
	 2pqtB1MzlllXtoviONkh/PEsWirxTfZAAWKNyoM+WX1N+KvuO/KAKgqreTv1cCc/a5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIYyzDO1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A5F60A2607;
	Mon, 30 Nov 2026 13:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WIYyzDO1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C8C31F0092C;
	Mon, 30 Nov 2026 13:21:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044906;
	bh=1vJ/nt3Td25XPqIvWiD3kApFXRx5NVLFKlzcb65mSSE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=WIYyzDO1siJLfi+gCPhy3qfw+8RJUVBy9OpsTDu600U/oXaKygCX12zw8RCkQivAZ
	 JZ4IYNH/8HAZc6Fb1jsEz5+eDFO+vSsxw6KLP6QvBPk4ciuSy3LDtJ60oxf25hB0ED
	 WHmEwewVlUtCYW7yJOID/tidH7CuElek74SBdbHKo4bF7i4A+EzOtuHF0rEP+L3msL
	 iU2NyJVjC3GsJVj+z1D4/odMmUxKfnMMtrcWnvOHgWZzUYIKpXcEEMF+pYcZWVKCXV
	 vm7tHAbnzs/Qt8vuiWNamUzdjUm5swyHufO28HQ8+S+9/Oreu50a+BiLBvCxzbiTOM
	 8N7VGONx2T8cg==
From: Jeff Layton <jlayton@kernel.org>
Date: Mon, 30 Nov 2026 08:21:08 -0500
Subject: [PATCH v5 06/12] scsi: mpt3sas: Restore unblock retry in
 _scsih_ublock_io_device_wait()
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-sas-abba-v5-6-487c39d1114f@kernel.org>
References: <20261130-sas-abba-v5-0-487c39d1114f@kernel.org>
In-Reply-To: <20261130-sas-abba-v5-0-487c39d1114f@kernel.org>
To: Sathya Prakash <sathya.prakash@broadcom.com>, 
 Sreekanth Reddy <sreekanth.reddy@broadcom.com>, 
 Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>, 
 Ranjan Kumar <ranjan.kumar@broadcom.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 Nagalakshmi Nandigama <Nagalakshmi.Nandigama@lsi.com>, 
 James Bottomley <JBottomley@Parallels.com>
Cc: Keith Busch <kbusch@kernel.org>, 
 Sreekanth Reddy <Sreekanth.Reddy@lsi.com>, MPT-FusionLinux.pdl@broadcom.com, 
 linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1674; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=TCk9/SbBXaguUKPTD4zLDjh6sOl3rBHjlYjyVLkwOBM=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrDXhcLYn8kXjkWMlJDgyry5MeSa53D+vZLFDbZ
 RkUljnGsEaJAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaw14XAAKCRAADmhBGVaC
 FVeFEACcI13EPmeneQUDZM1r2lOsg9dRV7IfTRI9GhD/wFdNG7Lz66zNjuH6ZmlWR3b3ASeMmQ1
 32+75i7eCFPog6dPh0nJ4qDGl77lru2TEvd+jRRn1lXSq/dTTpZcdW7PfJyLZFq/KcfBjU51+CL
 FhFfZhaLNw9YC7NJsuJbZRSfwwYkKgZaBuFD/4dqudoKkqW65uf6y4hL9xBDG1ppLctOciGVhpm
 8K/QjtgpMX/ZlTcuFxTJQkdiyKXA9XvpKY50VpxhIB4TAo6c4DDpE6HtqFO8/CD+4Dy7vrCCfrR
 oAmxjFaIE8F/zCmz/cbCryOznEzK0bhI7c8jDQl/XQ/vAE+t+vREY+Esv0QEO/LRNWBgohuDD0G
 q+ypusYEvXj9qGWJGLVBGrc1f62Mxs2SdoJlvwwpp0PQM0NFO+VANKIsYkeEa4uLJm5jS9w+nJ/
 VuADE4/mwpo2CUOqRinAYiGYdtMLSnHOmzdVfyBXho+w4Ygzq39hy8S2yjgHAKh5sVYpipx9/0e
 L7RvWkgZ08TSbjM7/r0Z9FQS5JghsKL17byiQUdJ8Zic/4NaC6J44ZiANQcnXZ4FXjZhLBQpFbV
 3IDGSfi/YOU7FDwT/UvzP2hJt4W2YJb0pSyToymzcCOf07SFnglPf/DZYK1hD8b7k5Ml8eFRcGc
 oHYjro+zf5zoKug==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

When the firmware reports that a device responds again, the event
worker unblocks the sdevs of the device. Previously, the worker used
_scsih_ublock_io_device() for this, which uses
_scsih_internal_device_unblock(). The unblock can fail with -EINVAL, if
the SD layer set the device to SDEV_RUNNING while our block still
stopped its queue. Then that helper blocks the device again and
unblocks it, to restart the queue.

_scsih_ublock_io_device_wait(), which does a TUR check, replaced
_scsih_ublock_io_device(). It open-codes the unblock without that
retry, so such a device can stay stalled. Use
_scsih_internal_device_unblock() in _scsih_ublock_io_device_wait() too.

Fixes: aee682fad6cd ("scsi: mpt3sas: Improve device discovery and readiness handling for slow devices")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 drivers/scsi/mpt3sas/mpt3sas_scsih.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_scsih.c b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
index b09dca981598..2e2e66ff0196 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_scsih.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
@@ -4265,10 +4265,9 @@ _scsih_ublock_io_device_wait(struct MPT3SAS_ADAPTER *ioc, u64 sas_address,
 		    rc == DEVICE_STOP_UNIT || rc == DEVICE_RETRY_UA)
 			&& count++ <= command_retry_count);
 
-		sas_device_priv_data->block = 0;
 		if (rc != DEVICE_READY)
 			sas_device_priv_data->deleted = 1;
-		scsi_internal_device_unblock_nowait(sdev, SDEV_RUNNING);
+		_scsih_internal_device_unblock(sdev, sas_device_priv_data);
 
 		if (rc != DEVICE_READY) {
 			sdev_printk(KERN_WARNING, sdev,

-- 
2.56.1

