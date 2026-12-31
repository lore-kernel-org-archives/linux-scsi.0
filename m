Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717349;
	b=QBf+PJS2YxH957o/5JE70OpJw7kIUe+A2ioWddYyflzE/DTNp1u2GQDiu8OXKfcdTGcJ
	 oyOVgixe3kXFvLeQVMOlOWldNxkFTjjIFo1Sm6XV3I4AlTsyzTRxNbIKSyye2f7r3K9Ei
	 TnHoAHoMYct55sdxog6pwi3YI+99edJ68gYAeNsgbvjMc2uFDJ2O72AhXWnlwl+T5t0ax
	 hrOFjWHlxda4lTOqn9O8MYCxN1UYluA1SKbQ2CZj3DNMP63Nw4rxlr1ajVtESbGsvJO8G
	 ppBseeSOUmRdRE9hhVvOgQrKY/KM879jq78Vjm+YXJyf1ZuD1shp2PYOA0/Xmzhdcxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717349;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=e7WGO8Dl6YllUFL5CoDy8fUnhRUD9oWTkEZ+7hidY8s=;
	b=avV7dZiZ5V+HqGx958rjzQ2NmQlY1ela63feFXrh6I0DSgJYo4BYWIazIzw+SlRkHOfD
	 t3OE5wico+QbaCkKzTf19gi1qA2Hx2/KbcjdFR1tQkKCCQdweyXIHv56AFnIwSQXj/fp1
	 HNjaVYi1jTxJVnLVGup9veOoIbfSIgfNGvTcyav6IElneNlNhdtxgmA6P+DwvWulkS+9K
	 tXHRKCPMu2FiVLPZTOCw1u4zpWov0nhSYaRJDqBDxdhVVQiXkWA5UPjkPMncYjkU9tNuM
	 1lSGxy2sg/DoTBd+XKRy29GpLIBvO2URgh145nIEz2DW7/GyYG+DR3xHE3MRg4XbDtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leap-io-kernel.com;
	spf=pass smtp.mailfrom=leap-io-kernel.com;
	dkim=pass header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=FZKv1m1F;
	arc=none smtp.remote-ip=160.236.53.149
Received: from mail-m16023653149.xmail.ntesmail.com (mail-m16023653149.xmail.ntesmail.com [160.236.53.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776DA606A699;
	Thu, 31 Dec 2026 11:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 776DA606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=FZKv1m1F
Received: from localhost.localdomain (unknown [222.130.22.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72df6141d;
	Thu, 31 Dec 2026 19:42:16 +0800 (GMT+08:00)
From: Dongdong Hao <doubled@leap-io-kernel.com>
To: James.Bottomley@HansenPartnership.com,
	mkp@kernel.org
Cc: dlemoal@kernel.org,
	hare@kernel.org,
	doubled@leap-io-kernel.com,
	yjzhang@leap-io-kernel.com,
	kezijie@leap-io-kernel.com,
	baikefan@leap-io-kernel.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/5] scsi: leapraid: Use SCSI result byte helpers
Date: Thu, 31 Dec 2026 19:42:09 +0800
Message-Id: <20261231114211.602265-4-doubled@leap-io-kernel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261231114211.602265-1-doubled@leap-io-kernel.com>
References: <20261231114211.602265-1-doubled@leap-io-kernel.com>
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
X-HM-Tid: 0aa2cbe86bf503aekunmfec901ef188a9f
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaThlLVkJCQh9JQk8YSU9JT1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkhLVUlJVUlPSVlXWRYaDxIVHRRZQVlPS0hVSk
	tISkpCTVVKS0tVSkJZBg++
DKIM-Signature: a=rsa-sha256;
	b=FZKv1m1Fpkw6DA4H4tgFKMJF+j+g7cDN96L3rV/o825immj7IhWvYEmPZh6JQzCTr49kunNfYETbynRox8PK5rJi3BEauMahNWBgA/X7G2yWl7G4V+pmt8z/XcmAUq1kqNZoHF0HDN2rPUfu0Uvr5LUhQI82MJYTRXgVqFNtBH4h3OurRVRlueXgjX6mXFC9Ii8e0DVCOD0iuMSiUuP5slqx5eqpIJH4QzutAzoiS15U4SmrWF578pIvK4eZxBiPlbOhrD003kr/xBJ0gzBPMSMvoEFKoH5YgWnGWnqdkX1rnsY8SvxlQywDmAfmFCNcokc1D4SD7MAgZX/gRs+K+A==; c=relaxed/relaxed; s=default; d=leap-io-kernel.com; v=1;
	bh=e7WGO8Dl6YllUFL5CoDy8fUnhRUD9oWTkEZ+7hidY8s=;
	h=date:mime-version:subject:message-id:from;

Use set_host_byte() and set_status_byte() to set the SCSI command
result instead of encoding the individual bytes manually.

Clear scmd->result before setting individual bytes to preserve the
original behavior of overwriting the entire result.

Remove the unused LEAPRAID_SCSI_HOST_SHIFT and
LEAPRAID_SCSI_DRIVER_SHIFT macros.

Signed-off-by: Dongdong Hao <doubled@leap-io-kernel.com>
---
 drivers/scsi/leapraid/leapraid_func.c |  5 +-
 drivers/scsi/leapraid/leapraid_func.h |  2 -
 drivers/scsi/leapraid/leapraid_os.c   | 81 +++++++++++++++------------
 3 files changed, 48 insertions(+), 40 deletions(-)

diff --git a/drivers/scsi/leapraid/leapraid_func.c b/drivers/scsi/leapraid/leapraid_func.c
index 6bc95b367929..ac65db0e4f97 100644
--- a/drivers/scsi/leapraid/leapraid_func.c
+++ b/drivers/scsi/leapraid/leapraid_func.c
@@ -587,13 +587,14 @@ void leapraid_clean_active_scsi_cmds(struct leapraid_adapter *adapter)
 		task_desc = leapraid_get_task_desc(adapter, taskid);
 		memset(task_desc, 0, LEAPRAID_REQUEST_SIZE);
 		leapraid_clear_io_tracker(adapter, io_tracker);
+		scmd->result = 0;
 		if (!leapraid_pci_active(adapter) ||
 		    adapter->reset_desc.adapter_reset_results != 0 ||
 		    atomic_read(&adapter->overheat_desc.thermal_alert) ||
 		    adapter->access_ctrl.host_removing)
-			scmd->result = DID_NO_CONNECT << 16;
+			set_host_byte(scmd, DID_NO_CONNECT);
 		else
-			scmd->result = DID_RESET << LEAPRAID_SCSI_HOST_SHIFT;
+			set_host_byte(scmd, DID_RESET);
 		scsi_done(scmd);
 	}
 }
diff --git a/drivers/scsi/leapraid/leapraid_func.h b/drivers/scsi/leapraid/leapraid_func.h
index a16390a71662..00e4b8105f5e 100644
--- a/drivers/scsi/leapraid/leapraid_func.h
+++ b/drivers/scsi/leapraid/leapraid_func.h
@@ -122,8 +122,6 @@
 /* SMP (Serial Management Protocol). */
 #define LEAPRAID_SMP_PT_FLAG_SGL_PTR            0x80
 #define LEAPRAID_SMP_FRAME_HEADER_SIZE          4
-#define LEAPRAID_SCSI_HOST_SHIFT                16
-#define LEAPRAID_SCSI_DRIVER_SHIFT              24
 
 /* VPD Page 0x89 (ATA Information). */
 #define LEAPRAID_VPD_PAGE_ATA_INFO      0x89
diff --git a/drivers/scsi/leapraid/leapraid_os.c b/drivers/scsi/leapraid/leapraid_os.c
index 749e50366dbc..c548c5806622 100644
--- a/drivers/scsi/leapraid/leapraid_os.c
+++ b/drivers/scsi/leapraid/leapraid_os.c
@@ -363,27 +363,28 @@ static void leapraid_handle_data_underrun(
 	u8 scsi_status = scsiio_rep->scsi_status;
 	u8 scsi_state = scsiio_rep->scsi_state;
 
-	scmd->result = (DID_OK << LEAPRAID_SCSI_HOST_SHIFT) | scsi_status;
-
 	if (scsi_state & LEAPRAID_SCSI_STATE_AUTOSENSE_VALID)
-		return;
+		goto out_set_status;
 
 	if (xfer_cnt < scmd->underflow) {
 		if (scsi_status == SAM_STAT_BUSY)
-			scmd->result = SAM_STAT_BUSY;
+			set_status_byte(scmd, SAM_STAT_BUSY);
 		else
-			scmd->result = DID_SOFT_ERROR <<
-				LEAPRAID_SCSI_HOST_SHIFT;
+			set_host_byte(scmd, DID_SOFT_ERROR);
 	} else if (scsi_state & (LEAPRAID_SCSI_STATE_AUTOSENSE_FAILED |
 				 LEAPRAID_SCSI_STATE_NO_SCSI_STATUS)) {
-		scmd->result = DID_SOFT_ERROR << LEAPRAID_SCSI_HOST_SHIFT;
+		set_host_byte(scmd, DID_SOFT_ERROR);
 	} else if (scsi_state & LEAPRAID_SCSI_STATE_TERMINATED) {
-		scmd->result = DID_RESET << LEAPRAID_SCSI_HOST_SHIFT;
+		set_host_byte(scmd, DID_RESET);
 	} else if (!xfer_cnt && scmd->cmnd[0] == REPORT_LUNS) {
 		scsiio_rep->scsi_state = LEAPRAID_SCSI_STATE_AUTOSENSE_VALID;
 		scsiio_rep->scsi_status = SAM_STAT_CHECK_CONDITION;
 		scsi_set_sense(scmd, 0, ILLEGAL_REQUEST,
 			       INVALID_COMMAND_OP_CODE);
+	} else {
+out_set_status:
+		set_host_byte(scmd, DID_OK);
+		set_status_byte(scmd, scsi_status);
 	}
 }
 
@@ -395,14 +396,16 @@ static void leapraid_handle_success_status(
 	u8 scsi_status = scsiio_rep->scsi_status;
 	u8 scsi_state = scsiio_rep->scsi_state;
 
-	scmd->result = (DID_OK << LEAPRAID_SCSI_HOST_SHIFT) | scsi_status;
-
 	if (response_code == LEAPRAID_TM_RSP_INVALID_FRAME ||
 	    (scsi_state & (LEAPRAID_SCSI_STATE_AUTOSENSE_FAILED |
-			   LEAPRAID_SCSI_STATE_NO_SCSI_STATUS)))
-		scmd->result = DID_SOFT_ERROR << LEAPRAID_SCSI_HOST_SHIFT;
-	else if (scsi_state & LEAPRAID_SCSI_STATE_TERMINATED)
-		scmd->result = DID_RESET << LEAPRAID_SCSI_HOST_SHIFT;
+			   LEAPRAID_SCSI_STATE_NO_SCSI_STATUS))) {
+		set_host_byte(scmd, DID_SOFT_ERROR);
+	} else if (scsi_state & LEAPRAID_SCSI_STATE_TERMINATED) {
+		set_host_byte(scmd, DID_RESET);
+	} else {
+		set_host_byte(scmd, DID_OK);
+		set_status_byte(scmd, scsi_status);
+	}
 }
 
 static void leapraid_scsiio_done_dispatch(
@@ -433,43 +436,42 @@ static void leapraid_scsiio_done_dispatch(
 
 	switch (adapter_status) {
 	case LEAPRAID_ADAPTER_STATUS_SCSI_DEVICE_NOT_THERE:
-		scmd->result = DID_NO_CONNECT << LEAPRAID_SCSI_HOST_SHIFT;
+		set_host_byte(scmd, DID_NO_CONNECT);
 		break;
 
 	case LEAPRAID_ADAPTER_STATUS_BUSY:
 	case LEAPRAID_ADAPTER_STATUS_INSUFFICIENT_RESOURCES:
-		scmd->result = SAM_STAT_BUSY;
+		set_status_byte(scmd, SAM_STAT_BUSY);
 		break;
 
 	case LEAPRAID_ADAPTER_STATUS_SCSI_RESIDUAL_MISMATCH:
-		if (xfer_cnt == 0 || scmd->underflow > xfer_cnt)
-			scmd->result = DID_SOFT_ERROR <<
-				LEAPRAID_SCSI_HOST_SHIFT;
-		else
-			scmd->result = (DID_OK << LEAPRAID_SCSI_HOST_SHIFT) |
-				scsi_status;
+		if (xfer_cnt == 0 || scmd->underflow > xfer_cnt) {
+			set_host_byte(scmd, DID_SOFT_ERROR);
+		} else {
+			set_host_byte(scmd, DID_OK);
+			set_status_byte(scmd, scsi_status);
+		}
 		break;
 
 	case LEAPRAID_ADAPTER_STATUS_SCSI_ADAPTER_TERMINATED:
 		if (sdev_priv->block) {
-			scmd->result = DID_TRANSPORT_DISRUPTED <<
-				LEAPRAID_SCSI_HOST_SHIFT;
+			set_host_byte(scmd, DID_TRANSPORT_DISRUPTED);
 			return;
 		}
 
 		if (scmd->device->channel == RAID_CHANNEL &&
 		    scsi_state == (LEAPRAID_SCSI_STATE_TERMINATED |
 				    LEAPRAID_SCSI_STATE_NO_SCSI_STATUS)) {
-			scmd->result = DID_RESET << LEAPRAID_SCSI_HOST_SHIFT;
+			set_host_byte(scmd, DID_RESET);
 			break;
 		}
 
-		scmd->result = DID_SOFT_ERROR << LEAPRAID_SCSI_HOST_SHIFT;
+		set_host_byte(scmd, DID_SOFT_ERROR);
 		break;
 
 	case LEAPRAID_ADAPTER_STATUS_SCSI_TASK_TERMINATED:
 	case LEAPRAID_ADAPTER_STATUS_SCSI_EXT_TERMINATED:
-		scmd->result = DID_RESET << LEAPRAID_SCSI_HOST_SHIFT;
+		set_host_byte(scmd, DID_RESET);
 		break;
 
 	case LEAPRAID_ADAPTER_STATUS_SCSI_DATA_UNDERRUN:
@@ -492,7 +494,7 @@ static void leapraid_scsiio_done_dispatch(
 	case LEAPRAID_ADAPTER_STATUS_SCSI_IO_DATA_ERROR:
 	case LEAPRAID_ADAPTER_STATUS_SCSI_TASK_MGMT_FAILED:
 	default:
-		scmd->result = DID_SOFT_ERROR << LEAPRAID_SCSI_HOST_SHIFT;
+		set_host_byte(scmd, DID_SOFT_ERROR);
 		break;
 	}
 
@@ -535,9 +537,10 @@ bool leapraid_scsiio_done(struct leapraid_adapter *adapter, u16 taskid,
 	if (!scmd)
 		return true;
 
+	scmd->result = 0;
 	scsiio_rep = leapraid_get_reply_vaddr(adapter, rep);
 	if (!scsiio_rep) {
-		scmd->result = DID_OK << LEAPRAID_SCSI_HOST_SHIFT;
+		set_host_byte(scmd, DID_OK);
 		goto out_scsiio_done;
 	}
 
@@ -545,7 +548,7 @@ bool leapraid_scsiio_done(struct leapraid_adapter *adapter, u16 taskid,
 	if (!sdev_priv ||
 	    !sdev_priv->starget_priv ||
 	    sdev_priv->starget_priv->deleted) {
-		scmd->result = DID_NO_CONNECT << LEAPRAID_SCSI_HOST_SHIFT;
+		set_host_byte(scmd, DID_NO_CONNECT);
 		goto out_scsiio_done;
 	}
 
@@ -832,7 +835,8 @@ static bool leapraid_should_queuecommand(struct leapraid_adapter *adapter,
 	return true;
 
 no_connect:
-	scmd->result = DID_NO_CONNECT << LEAPRAID_SCSI_HOST_SHIFT;
+	scmd->result = 0;
+	set_host_byte(scmd, DID_NO_CONNECT);
 scsiio_done:
 	scsi_done(scmd);
 
@@ -985,7 +989,8 @@ static int leapraid_error_handler(struct scsi_cmnd *scmd,
 		if (type == LEAPRAID_TM_TASKTYPE_ABORT_TASK &&
 		    io_req_tracker && io_req_tracker->taskid)
 			leapraid_free_taskid(adapter, io_req_tracker->taskid);
-		scmd->result = DID_NO_CONNECT << LEAPRAID_SCSI_HOST_SHIFT;
+		scmd->result = 0;
+		set_host_byte(scmd, DID_NO_CONNECT);
 #ifdef FAST_IO_FAIL
 		rc = FAST_IO_FAIL;
 #else
@@ -999,7 +1004,8 @@ static int leapraid_error_handler(struct scsi_cmnd *scmd,
 		dev_warn(&adapter->pdev->dev,
 			 "EH %s: SAS dev or starget gone, scmd=0x%p\n",
 			 str, scmd);
-		scmd->result = DID_NO_CONNECT << LEAPRAID_SCSI_HOST_SHIFT;
+		scmd->result = 0;
+		set_host_byte(scmd, DID_NO_CONNECT);
 		scsi_done(scmd);
 		rc = SUCCESS;
 		goto out_eh_done;
@@ -1009,7 +1015,8 @@ static int leapraid_error_handler(struct scsi_cmnd *scmd,
 		if (!io_req_tracker) {
 			dev_warn(&adapter->pdev->dev,
 				 "EH ABORT: No I/O tracker, scmd 0x%p\n", scmd);
-			scmd->result = DID_RESET << LEAPRAID_SCSI_HOST_SHIFT;
+			scmd->result = 0;
+			set_host_byte(scmd, DID_RESET);
 			rc = SUCCESS;
 			goto out_eh_done;
 		}
@@ -1020,7 +1027,8 @@ static int leapraid_error_handler(struct scsi_cmnd *scmd,
 			dev_err(&adapter->pdev->dev,
 				"EH ABORT: Skip RAID/VOLUME, scmd=0x%p\n",
 				scmd);
-			scmd->result = DID_RESET << LEAPRAID_SCSI_HOST_SHIFT;
+			scmd->result = 0;
+			set_host_byte(scmd, DID_RESET);
 			rc = FAILED;
 			goto out_eh_done;
 		}
@@ -1042,7 +1050,8 @@ static int leapraid_error_handler(struct scsi_cmnd *scmd,
 			dev_err(&adapter->pdev->dev,
 				"EH %s failed: Target handle 0, scmd=0x%p\n",
 				str, scmd);
-			scmd->result = DID_RESET << LEAPRAID_SCSI_HOST_SHIFT;
+			scmd->result = 0;
+			set_host_byte(scmd, DID_RESET);
 			rc = FAILED;
 			goto out_eh_done;
 		}
-- 
2.25.1

