Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530615;
	b=esQ2RZNyaZOlQcDLeKZkAN1+jh3dUCg13Ocwk3hdiYnw5twYNRylx6oitQFchCg/lNjT
	 IgsWISaL/ahrO2RgFrT3CJgWZ+4LTgcbv3zn2Es5kocMecFCq1JrejTvYPfy+IfDWfAfO
	 Dz8oFED5x//WuU3gj+TwDmY2YyZhP8xNy7rFm1F1hYZ+QCqKRugEURlihnMfMNSuT75+B
	 bzaUZygNy3CL9r2Entx6wBEsmyC2oYpuIzIqvoWpUNE5SlVRpwNqNt9bp8RCBQUdAU1xB
	 LVphJNusni6WBexqgui1RZ6fXyaD3/Ka6Ia2DYUkVU3ctqaonm1rP5vbJ8Avt8Qf5FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530615;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BV4XTiotw24fLkhXESO5iuoh/jUReCxYLkwAimvg/OE=;
	b=gkTA4fbF+QLC97VIg4Ut1A4sHTLJ29PvCfkTd3wSD6mN/DpkJDIx7lFqP/rU68UGLCzq
	 DwH7Ycjs82zDZiwn3qbIDJv3MVAJmYP0nXVu4ZIdDfj+2jUdPIkNNHkmIp9W+5mAkAV37
	 BVMhaVYWHClbmjK1T293x7kAcntjg26PwKEawdJdFfQf0R8mcA64W5+fwUzecWzKXFcS8
	 6fGaskdZiQqyZ3diBiGmQ5gWWNeD9ASH8MAWMnKnqljRHzpnV57Q9HSX2YKIll/jHMtYk
	 LS6z2eir4xUl/RmNGnuTSrkEzInYsceRTSZzLtQbAV85tOD0h1vFScyXOLcdwpvPhgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMEDhwCw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B58A60A2603;
	Thu, 17 Dec 2026 18:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMEDhwCw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAF101F000DA;
	Thu, 17 Dec 2026 18:03:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530615;
	bh=BV4XTiotw24fLkhXESO5iuoh/jUReCxYLkwAimvg/OE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JMEDhwCwmcpECibiHYSYVH87Jp5wCZxfVCdeP5A0arJHZnTi91xHDfrttJ/fzFDLJ
	 vZq5tgs3CFTHTCYhWRPZFkuLpsHwAl774doEZbDiBWCXtyYpDbbayQR09b/NW2srM2
	 +yV4+CYZ0gJj8PNDp8CiLOX22dzeIxtLyGiCD1C/3n1vo9aAEG/NOouy12OTJY1U5f
	 QmzksplaFAgVidqtImb/7yLz9GwfiAJhgpa/aMTpvPWF3eJqhTbpqMvyYQJcTzrw8u
	 kEGqZpdX6nZgKHf4VW2LDiJm29tgvtdv8LxugiKdegq0ZJ0olehB8st7Y7VMs/JE5b
	 0TLTgitIPiKAw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Douglas Gilbert <dgilbert@interlog.com>,
	linux-scsi@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 02/12] scsi: scsi_debug: Abort COMPARE AND WRITE on short data-out fetch
Date: Thu, 17 Dec 2026 18:01:43 +0000
Message-ID: <20261217180314.3449707-3-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <20261217180314.3449707-1-lee@kernel.org>
References: <20261217180314.3449707-1-lee@kernel.org>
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

v2 => v3:
 - Rebase onto updated patch 1 and latest linux-next

v1 => v2:
 - Rebase onto scsi/for-next (no functional change)

 drivers/scsi/scsi_debug.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
index 3c8852cc2af7..cd15fc6c120d 100644
--- a/drivers/scsi/scsi_debug.c
+++ b/drivers/scsi/scsi_debug.c
@@ -5787,10 +5787,14 @@ static int resp_comp_write(struct scsi_cmnd *scp,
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
 	if (sdebug_dev_is_zoned(devip)) {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

