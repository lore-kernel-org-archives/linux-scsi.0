Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908365;
	b=UPW077VzNDdqf0XEi5/H8Arm1V3+HpMlpdqEbKqgT40aQ+vhtCV9jkCxUgKbRQmsZ/im
	 qbE52ODpozZ/kXWLIYX2cgCcwo4CRKBGD9I+UcdI44+PZAiIXKV9OlDSG2u9jAP3MGRQ0
	 jXozOg2owy1S2XvtxZF22lIYmufGE7PiWbs1KHs3g/DiSeR1dSmhzpeIlixue14c1tO3o
	 7HdiGTuw2Ye5eADEGhitR486Rg21wI9bAy26aDSkFxrUv6YBzNILe23T20axYW4Z6lqI5
	 tKlb4op55e645b8ZNFEKKJadIlYrWTbCKXYlsNFSsd6BmdUID7BNfUwkubJCYzHaNfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=L3LqBDg/66MJCCbKtPrnVqrH5MrM7RRKnYF4X3xPPKA=;
	b=j0mqRaQp87tFH6oECDZ26HELPf6GTvT6lsnDAtHk60tfrQTyfAzLxqaDSXI+2G+RIvaH
	 MhnfmL9aYZdD9ZvQE5WUw5tluW4LldSxAsM7lYvD3PvjE7Z4PMMoW2zlpILMGHE8NVOtp
	 ROufcPrZi2KEBtML4TsWSqH+Kv8hlcES/w1YFF4uxXgHWogXazaJic7PQdAqyfcIuL/Tp
	 bU9MvSS1UVcKPSeSsXbsOqDCdy0zaGBrZSOOg0QXWl1pxk+QRRjEbkYJAQVQZrjM7AGok
	 kQHlgtwMt/veAPNmgFqVjLQa7xgokWc/ILgQPNXOErMGnGiRYKWiL3uAuV9Kiyopw9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MuZ1dwPI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 475AA606A31A;
	Thu, 10 Dec 2026 13:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MuZ1dwPI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A17511F00A06;
	Thu, 10 Dec 2026 13:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908364;
	bh=L3LqBDg/66MJCCbKtPrnVqrH5MrM7RRKnYF4X3xPPKA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MuZ1dwPItVzdMAq3D+AejgCK25sAmiiP7lA4tFhzEb+EzIjVuzzy3hRyfFbEfN85S
	 oXixL6mR7tzEaC7SqKRpQveYdKuXe/mmCYvEmszfTLxgTAURankT9BTOzvS9g5ug73
	 VbNxTfJroIY+WM4ztybcT6SRwAVzRSYtlI2e5aFF7ywJMdGSAnlrYN+lJ4dS0NxNDe
	 9KXJRUtYzN938UK8yn38JoxUu6/TUSi+IbZRBPj4wzwuKv4MqPmguUpNUxqfSIesd3
	 ZrqLkbzyUuGrWDgC+EmyjCVY7ZZ5R5tvSNA/iC+Gm2PoTO+jlJ8ADG7ELu6il1ACMm
	 TK2LEMkswX58w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Douglas Gilbert <dgilbert@interlog.com>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 02/12] scsi: scsi_debug: Abort COMPARE AND WRITE on short data-out fetch
Date: Thu, 10 Dec 2026 13:11:11 +0000
Message-ID: <20261210131226.2354828-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210131226.2354828-1-lee@kernel.org>
References: <20261210131226.2354828-1-lee@kernel.org>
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
index 7920de867b0a..862c043bc2b8 100644
--- a/drivers/scsi/scsi_debug.c
+++ b/drivers/scsi/scsi_debug.c
@@ -5770,10 +5770,14 @@ static int resp_comp_write(struct scsi_cmnd *scp,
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
2.56.1.987.g2ec0ab4260-goog

