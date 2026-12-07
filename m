Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641082;
	b=4gI9GWH9Vzei0ZOmdQ4JfpJL0zkfCUws1CvEes4KwY8anxeX9W1aEHX9F5E0YZ80LINt
	 jWI79hIAPhWlFzJMe3SR+7j382uHgtfYtaXWHfi3o40mhSraXq4D2OGKrVKtH2QsSlqRj
	 j7t4/7Xnfwm0ZYhIQyPftks7ocUzX7YUzS5Wgyy6IvbnNf7/IahgJypmAyrSqXJVJDrPu
	 gL+ro/DORxeMYFP1UiEvM+h/ZupUWMa40QuOeTAqJup/NLiz46FLZJIbbcrGROM/N5TVE
	 MGQpaocMVXwasHivM0HpbW+pFrqxGxr87IdBijAmsnAb2NWyBhwolfPUaFoyW9AaFtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641082;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4OoqihZdABo1twnFS6hzhhErpJDXgCqc1Fd7xglH164=;
	b=U4YaAh5lOjkOzcISeAeifZY4mXUdkyA7U90hPNdj6HLlDDCbCg9fEnZHZBEuNpOF5i9s
	 iviK9KJtdTOPGsANIjp6/NjslctqKKC+OJPCATlXxWFAZz1BB8JCm3gjbbkPkijN/nDtw
	 Fosq7lYN1CYoqfWpMtQPOKsAR2iQWLck5W8PNY6vEsn+9LJkHStqgVSTRJ5dYhIVjD1z5
	 T6WUZJn/86FXvVkBsUnYH0bqNaRpF+/ba3cEJax4z/wTDLTLqkxEvWRq07n3wc5Cm7eme
	 0+0efzGBK5B8zEbwlGABrq5LU9QRo0H6H6D8gk4+l/BQsW3RuqhkfRDYbj/U7/F2dVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kiz+Rv9b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D857606A32D;
	Mon,  7 Dec 2026 10:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kiz+Rv9b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E286E1F00A10;
	Mon,  7 Dec 2026 10:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641082;
	bh=4OoqihZdABo1twnFS6hzhhErpJDXgCqc1Fd7xglH164=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kiz+Rv9bo1Hm5eUtfpYymjmW+mnQ3qJWj1Qp9oj9zJRnIQUMv93A6tZsGH6QH99DR
	 x+KcYjB5hE4YKACC52yhLYNnK0jqWM2pR/nKXWWmMj0rdVWhjvKCso1DHTU2sXn96u
	 o4SCQ4TYUdJJIolj02ghCvgvElCoTp62erYt7RyL5Kq9EvFql4oiO4xzveSR7o+4ZD
	 8tBJeSMa2nnLlZAD/L7koiw2y0MKNqSO7WFzmLs3akcWNR7R7PBG/4Z054GijhLC+x
	 NVQXlwVAvHoXZPxHX/zIfq0BpT5SsNlN3LNtBKDPMK/0OM2SNy2X4zVstMEEcOiuds
	 RiwpaOZp+vS7Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Douglas Gilbert <dgilbert@interlog.com>,
	linux-scsi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 02/10] scsi: scsi_debug: Abort COMPARE AND WRITE on short data-out fetch
Date: Mon,  7 Dec 2026 10:56:43 +0000
Message-ID: <20261207105742.2643076-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207105742.2643076-1-lee@kernel.org>
References: <20261207105742.2643076-1-lee@kernel.org>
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

resp_comp_write() allocates a zeroed buffer for the compare and write
payloads and fetches host data via do_dout_fetch().  If fewer bytes than
expected are transferred, it logs a message only when verbose mode is
enabled and proceeds into comp_write_worker(), silently overwriting
target blocks with trailing zeroes.

Fail the command with DID_ERROR and jump to cleanup_free whenever
do_dout_fetch() returns fewer than dnum * lb_size bytes.

Fixes: 38d5c8336e60 ("scsi_debug: add Report supported opcodes+tmfs; Compare and write")
Closes: https://sashiko.dev/#/bug/linux-9c53eaf2-85e9-4f3c-bca9-408b926e71e2
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/scsi/scsi_debug.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
index ef679ee85708..b8a93516dba1 100644
--- a/drivers/scsi/scsi_debug.c
+++ b/drivers/scsi/scsi_debug.c
@@ -5736,10 +5736,14 @@ static int resp_comp_write(struct scsi_cmnd *scp,
 	if (ret == -1) {
 		retval = DID_ERROR << 16;
 		goto cleanup_free;
-	} else if (sdebug_verbose && (ret < (dnum * lb_size)))
-		sdev_printk(KERN_INFO, scp->device, "%s: compare_write: cdb "
-			    "indicated=%u, IO sent=%d bytes\n", my_name,
-			    dnum * lb_size, ret);
+	} else if (ret < (dnum * lb_size)) {
+		if (sdebug_verbose)
+			sdev_printk(KERN_INFO, scp->device,
+				    "%s: compare_write: cdb indicated=%u, IO sent=%d bytes\n",
+				    my_name, dnum * lb_size, ret);
+		retval = DID_ERROR << 16;
+		goto cleanup_free;
+	}
 
 	sdeb_meta_write_lock(sip);
 	retval = check_device_access_params(scp, lba, num, true);
-- 
2.56.1.915.g69d5ec7298-goog

