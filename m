Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203113;
	b=pgs6hPBywQUT4YhamoFaaaWp/cND/xlbj4OoW1GaxNxwyAStX4upRY6VqMJFjqvPxj8w
	 ec4eLOprnzDvMIVam+YfW0wyeM3OyxP6ekQbrQjJCp8ZdCx4vAI0jSKUmiX3rweh6lsaP
	 IjJJ9JTRJwxIHEhCDT5qYQHMBBI8bOoOIkDwINIEFUEfMofKHGFzr8CQof2a+J18lXTdm
	 mSTjAkVqaTBa6Lh8LMUgtNeTqiSJwkRfqZK61rkVOF1lAebqbmr9ZXViaLsfBYLVKt1oc
	 Co9408RKA4Lnd/B1X3auej9s4ybdVHJFJbNj2dLRWtejUD8mhZlb0Ks+fcYUuxdeASA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VVZ7Zw1wr8P4ofSm02zyh/FHHgTW6oLEA0OfgzVDg24=;
	b=XY5i6y92SEWwP7l9GB19P9OFmMfWFAq/StQJxXML7/5nKbVQuGu4G6V2uxYyZA9FmP55
	 lS+qHm6ZpWwfWvT7CDBUjDPLj+7KESS9GBrxc2/lTiS7njZFoevYVW3TcY4iulR6i7df1
	 QLVKVaqZRA16q3GsXTrammESXqTHlaTqA1nLnnNPRAt0wOW99Xdk7LbGB+94fL9EXUK1k
	 2SQwfZ4l441EPR+s1kNlk2xA9lwueIEOb7aD/3yCJ82K2JOipmWUzFz7Lj6jLElWxKBAQ
	 zL4dzmLM25AF42JTpCT6cE9UckWMryA8x/f74STEkCPNiuqqdRCX8zVtIp0qjppUK7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sDQkduU3;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E462606A31D
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E462606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sDQkduU3
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a18d15c4cso537852eec.1
        for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 15:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797203112; x=1797807912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VVZ7Zw1wr8P4ofSm02zyh/FHHgTW6oLEA0OfgzVDg24=;
        b=sDQkduU3abWlcJyybqBwZ/ki1xshjDZEzYlUjWdRvdOOfMSZjMPkdwU0pb+q9vHRt0
         Z+e3U2r7ZWdb7dt3kpEW/6C7Fk/6Vn3xOAsYsscjQJbVPUll5XtRstq+E+6w1kAvlNRb
         x5+etxSbYlMw9rmsycr63TyCtrdYbiTS23/+dp6YWuUi6cgsJEtsZDubjMUTZASF537d
         cx4mdluSvLAO2GwdocJ/z00ViTRotrbjJ1KyuFT4b7n04PeZwdIPwokV5/akfZSSU2Dy
         L6neFGZzxLLsif5QyT8ExQZ1cFKoT0TAK6oIZw77OfMMrIKIpFGM9z2BaX+B+/HtUstI
         fikA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203112; x=1797807912;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VVZ7Zw1wr8P4ofSm02zyh/FHHgTW6oLEA0OfgzVDg24=;
        b=flndQuL4KZ+sy3taER2MzfXCN5S45Gtwkm1GW0uBP16vD3wVRNUQYaEv6QstXyzAuv
         u7uWiqmyu3KPahCabL5q3zi1oSFd13oOiSN7AYjtl4GpCAaSZzeQ+l129LBxyV8/kMZ+
         tiKPiaGy/Xu9CmPaMfcOJ3YXLkUj6c+f90X8K7lJlHIEUA8Lll9mnwdeuvX1PXEsU4QW
         I5cghqgJ/lN24nTyQBRgUeANefyzET9qp0KNahBktOOxZ5Nzg242ls26eqYbOLD/obHF
         tAKRfqR/WD556ONxRB2mIPLiZH0cMCyHnw4rpYxu289F2/8B/Gpje1A+q2rGckrSfjJF
         nmSQ==
X-Gm-Message-State: AB4q+uHWPbHb44zUuPbHqVeCQybx36CAnpdw/8ZkeKAM/hE9ePo+Ww+v
	WT8KqWvsLFryomI2C8NpBzLVO5/BT96q/PGpshnfGFOzX79JEoGZ7LRSYeRLSQ==
X-Gm-Gg: AZFdTZcC0zWJyx+llSCuv2iHCXyJILt0MZ3Z8vpJ1CCw6sVe382mnAR0x53xbfpMfzH
	8bzFxSHfvE7eqJLWSVbIvdCTe38eddqvqur9hkT5GzIBfAXod0UUjgHfyjTtyEMuf2QKbk/38zj
	NOBfDdJ44bWeojB2PiKtsT09XluI7KwpFSMsxLIxc1Uvow0FDDH9LvQYs0NuzQ+TrwY24Vx1SEf
	tVKlByegv2rXTykOAz7f5bQa8YzYnFk2DpvoJh/w5eLdiKZ+87x7lcgeBl8VNMQU0qPNZJVUBuy
	1ZplBhl6j77nPWKetjL62Tgiz/pqsU3BkGzS5RntF/ACZaVVlNpuuqAN0DYlRtjj/LvrdQXVOLb
	ondGdHREwA067EnxB8E4PRIu2ghLm9hgYRljlHA419OPWtFSDNyf0EqDXq6AyKlyhJ9w3B9pHTn
	RlUmtOEDS0guR2wAcaJOuJzYX3XxSx7XklUclE3A5zXoaI80xcK3m/KUZrm7GTFnlpTQifFDRyX
	MTDkzD4CKHr3VlweXf4pfJux4ZkhOsQeczj4m0WXNMSgvy9DgeGml12y/xpbDP0kLgQVtLya+C9
	1Nih9ORunzR5Rhbnmn18JbNBk9FRcF47xu/9NxZntLGhjSZi+oueXp9StADFTpT8MTJo2D93VhU
	DQeLA/raEr8YH
X-Received: by 2002:a05:7301:4902:b0:383:71a:2b14 with SMTP id 5a478bee46e88-389f63943b6mr6975868eec.10.1797203112249;
        Sun, 13 Dec 2026 15:05:12 -0800 (PST)
Received: from dhcp-10-231-55-133.dhcp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm25873961eec.4.2026.12.13.15.05.11
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 13 Dec 2026 15:05:11 -0800 (PST)
From: Nigel Kirkland <nkirkland2304@gmail.com>
To: linux-scsi@vger.kernel.org
Cc: jsmart833426@gmail.com,
	paul.ely@broadcom.com,
	nigel.kirkland@broadcom.com,
	nkirkland2304@gmail.com
Subject: [PATCH 00/16] lpfc: Update lpfc to revision 15.0.0.2
Date: Sun, 13 Dec 2026 15:30:06 -0800
Message-Id: <20261213233022.89178-1-nkirkland2304@gmail.com>
X-Mailer: git-send-email 2.38.0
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

This patch set contains important bug fixes related to cleanup
handling in both normal and error paths, and removal of outdated
and unreachable code. The max_luns default is increased and
future monitoring of CMIS-capable SFPs is enabled.


Nigel Kirkland (16):
  lpfc: Prevent premature fabric controller node release in dev-loss
  lpfc: Improve handling of fabric controller FW registration failure
  lpfc: Fix potential stack overflow in lpfc_decode_firmware_rev
  lpfc: Remove RPL ELS handling
  lpfc: Improve lpfc_issue_ct_rsp error exit paths
  lpfc: Range check user provided tag before use in lpfc_issue_ct_rsp
  lpfc: Rework calls to lpfc_check_unload_and_clr_rscn() helper
  lpfc: Prevent refcnt leakage via lpfc_els_rsp_rls_acc error exit
  lpfc: Improve locking in lpfc_els_abort error exit path
  lpfc: Remove VMID DALLAPP_ID command handling
  lpfc: Refactor VMID locking and resource cleanup
  lpfc: Strengthen non-atomic checks before decrementing nodelist refcnt
  lpfc: Use the fc_nodes_list_lock in nodelist lookup helpers
  lpfc: Increase the max_luns default value to 65535
  lpfc: Add support for CMIS_RAL_ACCESS mbox command
  lpfc: Update lpfc version to 15.0.0.2

 drivers/scsi/lpfc/lpfc.h           |   1 -
 drivers/scsi/lpfc/lpfc_attr.c      |  48 ++---
 drivers/scsi/lpfc/lpfc_bsg.c       |  15 +-
 drivers/scsi/lpfc/lpfc_ct.c        |  79 +++-----
 drivers/scsi/lpfc/lpfc_els.c       | 277 +++++++----------------------
 drivers/scsi/lpfc/lpfc_hbadisc.c   |  29 ++-
 drivers/scsi/lpfc/lpfc_hw.h        |   4 +-
 drivers/scsi/lpfc/lpfc_init.c      |   3 +-
 drivers/scsi/lpfc/lpfc_nportdisc.c |  27 +--
 drivers/scsi/lpfc/lpfc_scsi.c      |  15 +-
 drivers/scsi/lpfc/lpfc_sli.c       |  11 +-
 drivers/scsi/lpfc/lpfc_version.h   |   2 +-
 drivers/scsi/lpfc/lpfc_vmid.c      |   7 +-
 13 files changed, 193 insertions(+), 325 deletions(-)

-- 
2.38.0

