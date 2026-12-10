Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908415;
	b=M+BE1L9CvIFBVp/ruImbuyu3819WUVU8rD6gOtzcuRxOwX5b8qaErWXDImJWdvE7IGlp
	 nsfGlSZObxmUi2gWzBNIpBH52J2wIcImRkBkGmxdYdFKKQ8IPA47Z2PbhXPVmm7739PLN
	 4BAqu/ACAj6EUx6/aVBP9xE33j4Ko1CHj0LVI1z09FyZPkJh8eDCyLsjuyBWtEEVG+yz3
	 GRCuNMOOZC6c+wvSEYH2PoiereCHXcflUmdcwv8K5q3oxyC1dV6Y2wEEljCUi8jylaLaC
	 70hHREYWOpc5d5Z5mSTo4myRu26+U0ITlNCm5jn2t4iP5C8TGAaQbxfT5SoNn+Bl34g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908415;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wBJoMlX8UBA0JzuOYPT5mG4ZSN9LDNbLeTxGJocYe/M=;
	b=zlVl3kIPbBs9kDTFiXAYyD+vErly0W3bNPDS1rzHqrPP8E5S/0MoVcxb/skZXtl8aGC6
	 eSko4oM/EjURDaAfARux+tfduzjmnSItHJXzFJzxAwz3rWcIhYEUmyc5Y2wSiTM15b6Kz
	 paO9eArcho0MUW6fP40I6mjF5P7SNsIon5sbarx8cZppYgYBOqHXKkrS8rxlQOlch4qlH
	 unm3YShD/eQfQpVOGNF/VZTxky08fHtiN5srODdNrkESkiwPLrX57VvM9Lp6jv+X/rQRl
	 0HawMAmezg9dhUXCMIgxNOBN+Zuu6JqvhBgVuezFSpxrGh6soPBVUomiKy74IJwl3hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HuWvkdgm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B4B606A31A;
	Thu, 10 Dec 2026 13:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HuWvkdgm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 235CA1F00936;
	Thu, 10 Dec 2026 13:13:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796908415;
	bh=wBJoMlX8UBA0JzuOYPT5mG4ZSN9LDNbLeTxGJocYe/M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HuWvkdgmZalsPoxxfsHF/Ku5D8pm/moclYugcadtah+qT4d9ywRv5CZRXco5S+qqi
	 I46E6cTxQVdWRm9LWtoL7p+lH+Xsd+6rkPNPl1IG3V9nkBbidE7S4+YLTEisSciniz
	 iHsGrcG+J0OFa9CEcO4QSnh0OW1ChGD7aPgGJsGEP5JaV/dXEPYWsBWzc6tLQI3Mgg
	 2JyCjgjz/1JWhTdX2mM/4w43FBsqDACOC+qz0vohRkEvvBVdASwaePw8NtRitHKJgt
	 GuQlyZ1Fg8hUlmvyKGUNxnXPgAmm4tJxPOMf0t/LXNGLkYKkH3CYRo3ruT3Afz0oGs
	 28tRAmaTTgpOQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Sathya Prakash <sathya.prakash@broadcom.com>,
	Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
	Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>,
	Ranjan Kumar <ranjan.kumar@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	MPT-FusionLinux.pdl@avagotech.com,
	Chaitra P B <chaitra.basappa@broadcom.com>,
	MPT-FusionLinux.pdl@broadcom.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 08/12] scsi: mpt3sas: Reject NVMe encapsulated transfers exceeding PCIe SGL buffer
Date: Thu, 10 Dec 2026 13:11:17 +0000
Message-ID: <20261210131226.2354828-9-lee@kernel.org>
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

Neither the NVMe encapsulated ioctl path nor _base_build_nvme_prp()
validates data_in_size or data_out_size against the size of the per-SMID
PCIe SGL buffer allocated for PRP entries.  A large NVMe encapsulated
transfer overruns the per-SMID DMA pool buffer and corrupts adjacent
memory.

Record the per-SMID PCIe SGL buffer size in ioc->pcie_sgl_sz, change
NVME_BUILD_PRP / _base_build_nvme_prp() to return an error code, verify
that every PRP chain and data entry fits within ioc->pcie_sgl_sz before
writing it, and reject overflowing ioctl requests with -EINVAL.

Fixes: aff39e61218f ("scsi: mpt3sas: Added support for nvme encapsulated request message.")
Cc: stable@vger.kernel.org
Suggested-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - New patch in v2 as suggested by Bart Van Assche
 drivers/scsi/mpt3sas/mpt3sas_base.c | 13 +++++++++++--
 drivers/scsi/mpt3sas/mpt3sas_base.h |  3 ++-
 drivers/scsi/mpt3sas/mpt3sas_ctl.c  |  6 +++++-
 3 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.c b/drivers/scsi/mpt3sas/mpt3sas_base.c
index bc327633dd0d..a53f869af5ea 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_base.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_base.c
@@ -2280,7 +2280,7 @@ _base_build_sg(struct MPT3SAS_ADAPTER *ioc, void *psge,
  * is used to determine where the end of the data memory buffer is located, and
  * how many PRP entries are required to describe it.
  */
-static void
+static int
 _base_build_nvme_prp(struct MPT3SAS_ADAPTER *ioc, u16 smid,
 	Mpi26NVMeEncapsulatedRequest_t *nvme_encap_request,
 	dma_addr_t data_out_dma, size_t data_out_sz, dma_addr_t data_in_dma,
@@ -2289,6 +2289,7 @@ _base_build_nvme_prp(struct MPT3SAS_ADAPTER *ioc, u16 smid,
 	int		prp_size = NVME_PRP_SIZE;
 	__le64		*prp_entry, *prp1_entry, *prp2_entry;
 	__le64		*prp_page;
+	u8		*prp_page_end;
 	dma_addr_t	prp_entry_dma, prp_page_dma, dma_addr;
 	u32		offset, entry_len;
 	u32		page_mask_result, page_mask;
@@ -2301,7 +2302,7 @@ _base_build_nvme_prp(struct MPT3SAS_ADAPTER *ioc, u16 smid,
 	 * without constructing any PRP.
 	 */
 	if (!data_in_sz && !data_out_sz)
-		return;
+		return 0;
 	prp1_entry = &nvme_cmd->prp1;
 	prp2_entry = &nvme_cmd->prp2;
 	prp_entry = prp1_entry;
@@ -2310,6 +2311,7 @@ _base_build_nvme_prp(struct MPT3SAS_ADAPTER *ioc, u16 smid,
 	 * contiguous memory.
 	 */
 	prp_page = (__le64 *)mpt3sas_base_get_pcie_sgl(ioc, smid);
+	prp_page_end = (u8 *)prp_page + ioc->pcie_sgl_sz;
 	prp_page_dma = mpt3sas_base_get_pcie_sgl_dma(ioc, smid);
 
 	/*
@@ -2347,6 +2349,8 @@ _base_build_nvme_prp(struct MPT3SAS_ADAPTER *ioc, u16 smid,
 		 */
 		page_mask_result = (prp_entry_dma + prp_size) & page_mask;
 		if (!page_mask_result && length > ioc->page_size) {
+			if ((u8 *)prp_entry + 2 * prp_size > prp_page_end)
+				return -EINVAL;
 			/*
 			 * This is the last entry in a PRP List, so we need to
 			 * put a PRP list pointer here.  What this does is:
@@ -2416,6 +2420,8 @@ _base_build_nvme_prp(struct MPT3SAS_ADAPTER *ioc, u16 smid,
 			 * all remaining PRP entries in a PRP List, one per
 			 * each time through the loop.
 			 */
+			if ((u8 *)prp_entry + prp_size > prp_page_end)
+				return -EINVAL;
 			*prp_entry = cpu_to_le64(dma_addr);
 			prp_entry++;
 			prp_entry_dma += prp_size;
@@ -2433,6 +2439,8 @@ _base_build_nvme_prp(struct MPT3SAS_ADAPTER *ioc, u16 smid,
 		else
 			length -= entry_len;
 	}
+
+	return 0;
 }
 
 /**
@@ -6619,6 +6627,7 @@ _base_allocate_memory_pools(struct MPT3SAS_ADAPTER *ioc)
 			goto out;
 		}
 		sz = nvme_blocks_needed * ioc->page_size;
+		ioc->pcie_sgl_sz = sz;
 		rc = _base_allocate_pcie_sgl_pool(ioc, sz);
 		if (rc == -ENOMEM)
 			return -ENOMEM;
diff --git a/drivers/scsi/mpt3sas/mpt3sas_base.h b/drivers/scsi/mpt3sas/mpt3sas_base.h
index 47255bf9cdda..94f564230aad 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_base.h
+++ b/drivers/scsi/mpt3sas/mpt3sas_base.h
@@ -989,7 +989,7 @@ typedef void (*MPT_BUILD_ZERO_LEN_SGE)(struct MPT3SAS_ADAPTER *ioc,
 		void *paddr);
 
 /* SAS3.5 support */
-typedef void (*NVME_BUILD_PRP)(struct MPT3SAS_ADAPTER *ioc, u16 smid,
+typedef int (*NVME_BUILD_PRP)(struct MPT3SAS_ADAPTER *ioc, u16 smid,
 	Mpi26NVMeEncapsulatedRequest_t *nvme_encap_request,
 	dma_addr_t data_out_dma, size_t data_out_sz, dma_addr_t data_in_dma,
 	size_t data_in_sz);
@@ -1519,6 +1519,7 @@ struct MPT3SAS_ADAPTER {
 
 	/* PCIe SGL */
 	struct dma_pool *pcie_sgl_dma_pool;
+	u32		pcie_sgl_sz;
 	/* Host Page Size */
 	u32		page_size;
 
diff --git a/drivers/scsi/mpt3sas/mpt3sas_ctl.c b/drivers/scsi/mpt3sas/mpt3sas_ctl.c
index b069dd384ed7..cce81ba6d420 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_ctl.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_ctl.c
@@ -883,8 +883,12 @@ _ctl_do_mpt_command(struct MPT3SAS_ADAPTER *ioc, struct mpt3_ioctl_command karg,
 		nvme_encap_request->ErrorResponseAllocationLength =
 					cpu_to_le16(NVME_ERROR_RESPONSE_SIZE);
 		memset(ioc->ctl_cmds.sense, 0, NVME_ERROR_RESPONSE_SIZE);
-		ioc->build_nvme_prp(ioc, smid, nvme_encap_request,
+		ret = ioc->build_nvme_prp(ioc, smid, nvme_encap_request,
 		    data_out_dma, data_out_sz, data_in_dma, data_in_sz);
+		if (ret) {
+			mpt3sas_base_free_smid(ioc, smid);
+			goto out;
+		}
 		if (test_bit(device_handle, ioc->device_remove_in_progress)) {
 			dtmprintk(ioc,
 				  ioc_info(ioc, "handle(0x%04x): ioctl failed due to device removal in progress\n",
-- 
2.56.1.987.g2ec0ab4260-goog

