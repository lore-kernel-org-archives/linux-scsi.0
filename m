Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797407773;
	b=y++P9DFndGfPokX4JixDm4vSg0OZDspz5EoiATz12FvBx2cgPIWDrz+eHtmenBGlPDHH
	 RQGRr/Sd6GM3ok8Jo4WwWRCA3Izad36oMx3QBXkT+fwD7N5JEkEK2c3RqaIfhvimVVhYO
	 aItqMb1AN/boT3Opu8V60wkeaupw3qXf9tZqKl9rt4TB+UjlYtZ7jJ6ecazr+Azhns0fo
	 gfbw2pRHhFMqI1F5/+6o0bZSHA6pJe58CAkqKlks9C7iygBTSBV1uB9CkmGrvITMGpVeX
	 IlfGoOaQrBRsCjVcJAiGSQWgpRluudJssC6qPuggAQjgKJyx3FiGaC7b9q9jX6adNjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407773;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WW2OwzlB8OmVnOYwC2j0vgPp/1ZlE9G+pXJKWLXHltY=;
	b=Ze5/VOofa0YmJMhLkdmEtVw0l26ggDIUFPwOQWNMFJwdK3+6k9nlvyC8NJ2x36MRAxx9
	 +7mZ0P2Bn2ipEnGpCOJrAxdVoyLNrKWOYLwdSa/EAizh7S259US9oXZVTQwii/m6T35Q7
	 Si8OTQ7I+FYITby9YHYD8aDHG9TQ3ujz5FjfhbHN34LE6RVstMOz2OiYHpfa9Jdla6qu9
	 e+gz6se4MSsPmEx34DBbIjDnr6NlIqeKBZVOFhQLbv+L/77A/3Bca+UfHyuH5btX8Foy3
	 5YGbcO+hR5PJikxVsXvBkE+p2Cym8cgpclINdVGvenP/JpSkj8f2ePHTaiUoMFDVa/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A/VaRVIo";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02570606A31D;
	Wed, 16 Dec 2026 07:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/VaRVIo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797407772;
	b=CnCQiRcggnAF6sqsGCz+8VAj9ZCqe3ATQ35ZSfje5j6V/ezVYE3zdNakJK8kQAuejA4d
	 kE26aq6Z9U6FUSbblbvO7hNUAph+y1bFtyv8gZ9IZVdNzajuLwFtTMcSVSaXfkHwnzcso
	 FqnsQ5JMYNRi7I3SDXjyi8RrVsBYsGXN8MEJ8qV2qJJ9PU4/mBsSMatbJvGPACZajh0a+
	 7mHrv/6tdKtjQpVwWhTljY34tr8AM3+wphlr8QOiZneKpwGRLoL2o6Tmq/1mw/i+AaiBv
	 LwHVBwNx8KVQ7w/iGxifh5Q8MLJUazkJjzTR2PNut1iOwIkOsdZxceMUGxlcgGJc0Wg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797407772;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WW2OwzlB8OmVnOYwC2j0vgPp/1ZlE9G+pXJKWLXHltY=;
	b=amtxPeXblmf2Ocs9Sdljgxf0HUMlBlG9ubhpF8ozK5Dct68myI7eZOHmejkbMRwfMscY
	 bbenMkgrlhLnmI/KFSi3NZfctS6jKQVM+8oCBR/M1hiyu9bgXhkac3qSRJ/BPiaEk223M
	 INAdIwxntcQGcoXAgPdQGa35VYh93PvPxraAXdUmv+CQrbcRyY0fxNHmXgX2nfTi6x3SC
	 JAGDpMZyRF12rBREaJo1TjXLlHcS3AXbsW0cpN3gmQWsc6RcgnBn4/gjrp7+LbgNNFvOE
	 yRELo+fX+tIGnSqUrgTGMooCxSeQpo3kzFjZLYPvHN1qJOsT6go8izcL5ERiqDkUUCw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 46DE71F01562;
	Wed, 16 Dec 2026 07:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797407772;
	bh=WW2OwzlB8OmVnOYwC2j0vgPp/1ZlE9G+pXJKWLXHltY=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=A/VaRVIo7QNR5nMnrdyfIsyxgK9MsIuGV03av+VJQgbym/qNpCi2UOl+pkDK4Ex2G
	 FdLi6/r1PCoL24C45G0TEV8OWmXVMl+wrOHYicTzMVGSONM/ym7AxKWI/yWwgcSzZ+
	 Iuie0zObXrKQLWj258Wfltn9usMm0MH+wiHt4Xf5eBMzi3LQ+IXKnewFkMSuk9kzzH
	 MzanzDFgbHJo6wMJqxdkV+4b5Vrl9l9Z60a9CXxWhVibnZe2F1TBbjucp2SscWiGWF
	 0RC5Px+8x7geXhthtg1KOdSEW+Lui9Digz6u770+YD1uQVhP31bnBL1Wj8L5NvygnT
	 EaxjeKT939FTQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9C72854558;
	Wed, 16 Dec 2026 07:56:11 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] scsi: target: tcm_loop: Suppress sysfs bind/unbind and
 clear tl_hba->sh
Date: Wed, 16 Dec 2026 15:56:10 +0800
Message-ID: <20261216075610.631-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797407770; l=2528;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=Vhr4basa59183/hUamKyn5/6PYUY3LL7NHEP+hm7IMw=;
 b=xYucsJm/qdt3Ov1YNKVQpOF0mAwP08JFhGx5qGVRg3b684nV0et6MLrd/tbJUcr9OHTN/U0nD
 9brJYG7GofiDgCMpFri0aSTbX1DQ4yLRZUUo5Yir9Lnpbjr9djMA+es
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

tcm_loop virtual adapter devices (tcm_loop_adapter_*) are created and
owned by configfs (tcm_loop_make_scsi_hba() / tcm_loop_drop_scsi_hba()),
and configfs callbacks (tcm_loop_tpg_address_show(), tcm_loop_port_link(),
tcm_loop_port_unlink(), and tcm_loop_drop_scsi_hba()) expect tl_hba->sh
to remain valid until the HBA is dropped via configfs.

Because tcm_loop_driverfs does not set .suppress_bind_attrs = true,
writing an adapter name to /sys/bus/tcm_loop_bus/drivers/tcm_loop/unbind
invokes tcm_loop_driver_remove(), which removes and frees tl_hba->sh via
scsi_remove_host() and scsi_host_put() without clearing tl_hba->sh while
the configfs HBA, TPGs, and linked LUNs remain active.  Subsequent
configfs operations immediately dereference the freed Scsi_Host:

  BUG: KASAN: use-after-free in tcm_loop_tpg_address_show+0x105/0x130
  Read of size 4 at addr ffff88800dfb03dc by task busybox/102
   tcm_loop_tpg_address_show+0x105/0x130
   configfs_read_iter+0x309/0x5b0
   vfs_read+0x6c8/0xb70
  The buggy address belongs to the physical page:
   page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0
   page_type: f0(buddy)

Unlinking a previously linked LUN after sysfs unbind also dereferences the
freed tl_hba->sh in scsi_device_lookup() and leaks tl_tpg_port_count,
preventing subsequent nexus teardown.

Set .suppress_bind_attrs = true on tcm_loop_driverfs so userspace cannot
unbind the virtual SCSI host behind configfs's back, and clear tl_hba->sh
in tcm_loop_driver_remove() so it is never left dangling after the host
is released.

Fixes: 3703b2c5d041 ("[SCSI] tcm_loop: Add multi-fabric Linux/SCSI LLD fabric module")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/target/loopback/tcm_loop.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/target/loopback/tcm_loop.c b/drivers/target/loopback/tcm_loop.c
index d29830b..983b4c0 100644
--- a/drivers/target/loopback/tcm_loop.c
+++ b/drivers/target/loopback/tcm_loop.c
@@ -93,6 +93,7 @@ static const struct bus_type tcm_loop_lld_bus = {
 static struct device_driver tcm_loop_driverfs = {
 	.name			= "tcm_loop",
 	.bus			= &tcm_loop_lld_bus,
+	.suppress_bind_attrs	= true,
 };
 /*
  * Used with root_device_register() in tcm_loop_alloc_core_bus() below
@@ -344,6 +345,7 @@ static void tcm_loop_driver_remove(struct device *dev)
 	sh = tl_hba->sh;
 
 	if (sh) {
+		tl_hba->sh = NULL;
 		scsi_remove_host(sh);
 		scsi_host_put(sh);
 	}
-- 
2.43.0



