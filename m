Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044904;
	b=Goc3w4MMVzE4YIG8uuQ3UH9Ss8NmjMhhwGFuwZyGUZrlaT273dIXIEDpV7yAcw5Cv8lY
	 xGigvOKvZFQjvMGKVn0ez0RPwSKcgEjqskJiPUpY1KLKSua+O4gB9A0v+iaIngVwK1cR5
	 BLqK8D0qAiQfzgxNSrAerVGPLZwTLCGNXGvilO7lwQkxPmvLvZD0Q4ALSNtGzqtRNVmRU
	 qWCEiJUBFGLpeOZRCbKPZ0E76GEixjHgDW8fuY2nth0NiKuExOHgc4YMf6eRI7QUMpp2j
	 0fblOf8vK4zn7H8VXi6qCi32NF+uwZs4Dhav3ymEhPDWuQZ09pdWee/LqROn2zPt8Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044904;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cGN8DUnra2UetvZDv626yfIhN+yF0MImjk9iaIc571Q=;
	b=SUPyp07g7IB8UvXvpYWdx61tYiIMTLue2CCPFjbCYmheaNcU0asba7IHHs7Hzda773o6
	 c0HTa5ZUmTPfP+bqoejsdiW01lOB+3ws4IZiUbUalhOzWGtqrPUkQm3srECEavADKDHmf
	 ctpNeSsw9YaqdlyiJ06I9l5jWH4cV4EcnrM9ee94HuoPHf0HtJ9X+OakTwessB1xcNdm6
	 MjNUtmCq6yfr6HMxMABvlGA9SZBL0KDByQlP8+XFojdb6byvk+YrV8rmXNe8PQS9Leeq8
	 4mvxEw5xJj4BCxE31EwJ/PgN7XMWAyHUaB/swzyYXUBUeCzClOLll8udWfwJC4Wt1vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VV1uujml;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CACC606A33A;
	Mon, 30 Nov 2026 13:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VV1uujml
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 209931F00934;
	Mon, 30 Nov 2026 13:21:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796044904;
	bh=cGN8DUnra2UetvZDv626yfIhN+yF0MImjk9iaIc571Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VV1uujmlNB6XFOgN6D3dRpZvpDaMx6qC0MPpiemrb04yemFlmPbGXgDNUMNrci4sM
	 vUkYOAyRZ0zaHp9yeGf41qEREDmTBEbLM70DVfSQO2iZktXo4qHTqg6TTTbXOsrZeP
	 SQd7xacdnskFgm81ImJw32o0NRmbfwsF5YCXXNto86pzDWrFaUpxTEZdVJ8K+a73Lf
	 W5q4/ZcdONYwYnXL68W4r9RILqp77aju6q2FY2Izr4OuaRCSbagW5R7az66VwtOUI0
	 Q+rPrKWxLkPU6sYfOtBsGYhENLP/nqpCNCXfkAUx32JPMoDWlKB8CbnOP3nNarVz9f
	 p8Owumroirk9g==
From: Jeff Layton <jlayton@kernel.org>
Date: Mon, 30 Nov 2026 08:21:07 -0500
Subject: [PATCH v5 05/12] scsi: mpt3sas: Fix pcie_device leak in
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
Message-Id: <20261130-sas-abba-v5-5-487c39d1114f@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1833; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=sIQ2dmUWTn95WjSr1TYo9MHuR8k8PNFMyZpVD7AeZJU=;
 b=kA0DAAoBAA5oQRlWghUByyZiAGsNeFuifV3hCfhujv/DjJjnoAEv2OkW1+vQT8TY32UZNfqy8
 IkCMwQAAQoAHRYhBEvA17JEcbKhhOr10wAOaEEZVoIVBQJrDXhbAAoJEAAOaEEZVoIV3bMP/1Ce
 fDxBPWaj+7cR9KS5+ByYkOA/u58Bel3yld04rsbdtXiNiXMrrnBDJN9NLFaMkqxSLGeVr4lhDBm
 /PKodV3rcTZQgiRmcB+/7NH1CJu185jpWOWgcppJ3+0i8fr+Wn25tsqGrK0EwW0MbJMp6xyNfHu
 E+7ZasMZXn2M1C81l2ca8IP/vyMIsmuiKOVSU0VTAMtOqpImcFYMHPjJMiTHxM0WK40ils5Iz9c
 gRnCGAFW1XWXc1TFRcAvXvyUBGMtlGnwbdJ5gKWbhBOIWd+KlBAyrmalJifASn5Y8kwoZ0vTnIq
 PQhMBvAiIfMzPcO/UTUR4BfOsdmUohglatbYxxAbe65Js5EvPDL5Npq4vLxZQxLlAbMehd/SBq7
 XeXRX4zi2bof3Ljl+qIF0QHoFL0Ri/lhdr7OhdMUmCwtt+/Xt3BLYF2vSmkLa7E0zzmYrQ9Y9TH
 kWB33qmr9gUVkt2oOYB64ngwUFv3P9q513jo7A0KAXBwfL0XQ8o77hOjoBSBxlUpPkYIhm81gVV
 0JZ8xbCHC+3ZiyH6GM5wtDnD5+vHSCF9iOcJs/pd54sqZxQB83iRC0D9+mRll9qK25gqYtFFpK5
 8dfKgVPztghZKwdT5sbPZ69x8IPBOgAQ1ItvHINKfKh8lIaLdd/CoBz1Hzx2YLIAmJmkr/e2i0G
 PVStI
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

_scsih_ublock_io_device_wait() gets the pcie_device on each pass of its
TEST UNIT READY retry loop. But it puts the pcie_device only at the
bottom of the loop. The DEVICE_RETRY/START_UNIT/STOP_UNIT/RETRY_UA
branch ends in a continue, which skips the put. Thus each retry of an
NVMe device leaks a reference, and the driver can never free the
_pcie_device.

The function needs the pcie_device only for the reset timeout and the
reset method. Put the pcie_device immediately after the function reads
these values.

Fixes: aee682fad6cd ("scsi: mpt3sas: Improve device discovery and readiness handling for slow devices")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 drivers/scsi/mpt3sas/mpt3sas_scsih.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_scsih.c b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
index 1743c5c89230..b09dca981598 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_scsih.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_scsih.c
@@ -4238,6 +4238,8 @@ _scsih_ublock_io_device_wait(struct MPT3SAS_ADAPTER *ioc, u64 sas_address,
 				tr_timeout = pcie_device->reset_timeout;
 				tr_method = MPI26_SCSITASKMGMT_MSGFLAGS_PROTOCOL_LVL_RST_PCIE;
 			}
+			if (pcie_device)
+				pcie_device_put(pcie_device);
 			rc = _scsih_wait_for_device_to_become_ready(ioc,
 			      sas_target->handle, 0, (sas_target->flags &
 			      MPT_TARGET_FLAGS_RAID_COMPONENT), sdev->lun, tr_timeout, tr_method);
@@ -4259,8 +4261,6 @@ _scsih_ublock_io_device_wait(struct MPT3SAS_ADAPTER *ioc, u64 sas_address,
 				}
 				continue;
 			}
-			if (pcie_device)
-				pcie_device_put(pcie_device);
 		} while ((rc == DEVICE_RETRY || rc == DEVICE_START_UNIT ||
 		    rc == DEVICE_STOP_UNIT || rc == DEVICE_RETRY_UA)
 			&& count++ <= command_retry_count);

-- 
2.56.1

