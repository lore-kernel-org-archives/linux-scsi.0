Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273169;
	b=1RvmNJAnbC+UCue6OMALraJTuIzV4BSUdu0meBY2YaV5Pd2O2qVROsdObCSd277t3bk2
	 yYXIMl5Zey7cUX3Z8Fx1gTCZOaL8AA0hzktHoBPgH8utyZ/gwlF5KYuNWnw1ntwQSHozQ
	 mrLI1r4fe1lE0ApfOVZEEmYvev8Zn3nhEmAL+ptkZI6Dh8zarKGZ79bhpfenvSUMQmyoB
	 yDoxDDm7jNLhVnHPl639b07QMowxEk6Cv4FlhpIEI6JCGokzPfOGm55HQVxYowprL/M7N
	 z71P4iB5BVrQZi/byGI79XfiOyhhA7opuQ+LyBmKMHLJIDIQmd27w1oqL3XOyrhCOVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Akzm0BW1UKBzpff3HE25BGZyoT3MRLG16r62bD0mfS0=;
	b=3Dk/Wxm8fEUwsPvoU5Sdz+QHjZ4yN2ZcGcMQwhxILV4E3DlYme0myruPOiY+UbZpmyLj
	 E4jaXbjEE8vjjTGX379u4XUsrcp+t63uvgwVYPQQrx2wParA9lQk6H7bnfPl1H0M4tlMH
	 A2Lip7o4Cv4mHP5APnwTc2AoKLnpiZ4s19HujQf7y7CkUvPpPrOljB/VxYsz4wSQ1LJhw
	 1CU6UN61FlkYW41kF7glUeJDee0ucO3XbMmcP5ArHYHXrBX0gW8YWFhfIRGtdMXwpCCYK
	 A3k51B+VdcB5ofR9eRCc53QjOCX6uhF7ugptpj7L/01FibWD7wBgcxGKq8uVW6s2lGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WIpQN6oU;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6183606A322
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 08:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6183606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WIpQN6oU
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so4734781a12.3
        for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 00:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273167; x=1798877967; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Akzm0BW1UKBzpff3HE25BGZyoT3MRLG16r62bD0mfS0=;
        b=WIpQN6oUmOuXq80ZtU3DYbcaGgNrBWPKDGly5thOs9QbgmY5oSiMeuG28L37M/r+bq
         LmPirQIqU/ccEFUY5c11ANHHem8OXA61VzaZuOkPE/Ta2KkkEVqvaZd3rK6gFSuwhIiZ
         JWyM4icnRs77O0RzVZCmDeryU3Dfyc3KplV/m71K1gpYi0C5fSviKgzDsajMJaOry/bc
         GOm3RuCynHIIzWRa9G1/OBHHGSCGWQxFPwDq4ZHtUiY4muofth3BcAvmlD4MPRQpkmxF
         FW/sTmBP1aOnLTaok+/rYMtPFZr5qt9H6C1ab9ci/Ffmqa8WEvJjHRhi0EiuAWLOcTgb
         cJcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273167; x=1798877967;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Akzm0BW1UKBzpff3HE25BGZyoT3MRLG16r62bD0mfS0=;
        b=rjwyuke6FpMgtNdjA47hkKzV6yc/h5PageZmNGM2uHorDwvtRFqK4kjKb3u0Waw/Jp
         MwLKsAQV/6EUSHSiE0WJoEtn4buAnQ0U8fd474bl5rYVF6gfEcK23l0KEb7yqmbBQJ3w
         s7qswKOK8h8FOCpgJzr+7dVz2MJhx1PMrXHyS9ZykzsCl114GEDg94disctMHJtdsa/R
         hqQMcLwzI9B+el8/0BmEo/a1BoGyWjL/afO448rrn+30Nnhg7bbiVKZWo7RzHcENle9X
         hS/JwFQdfy/BQKhViTC52pvUQoteSZFbjC3RnAA7PdofE8cWbRwjtMrggiW92zqEp6qT
         iorQ==
X-Forwarded-Encrypted: i=1; AL+hErGccbfzcEA9VnoXJTXyXGUkbAi4zLa8zLLQh9gSC0toBDhK1+ju1cUiyHhWnQKdz8PlMPxVRcAMFwAT@vger.kernel.org
X-Gm-Message-State: AB4q+uFFSxXJqr+sbmNBboh7Wj2QOTCXRBZQY9Bn3KlVOY3zk/NNH+Aj
	unmCt7dLNrxYC4QIXbMUTCfoEtTKZ1utVL20dKw39h0q8G7Zam0vMD5e7smsJ9mAzWPUOi1Rago
	jxEg02mE=
X-Gm-Gg: AZFdTZf3jCxcg6hfnhAFpcP0aJXngZFPDzGy31MoUH0859ttWoT2bBmUzWQpiaUyust
	MqDD22FIC4YQYS3Yh8Jz/+/QNtrzbSAJvJ1TjWSLCLDz8XlXBUmzDP/xNMCNdp6ASfpSMLeGrKP
	kXP28I7A7rdx9+Mk3PV2/58DImc+V4q09jhJYhPjB5Lid34OVR3b4m+BXihpd2WlDASaPUu53rk
	sgN0Tju4ucqoKuPs3VJ+oPW5FynFfSY07r2WoqW536ge6eVtjnVt1WlvElUMo2FmyELtJHs1BkK
	Yyv2GcEgv8ITYbNjL7C/1WG++E0vo4MuQn8uaX5n8R6ExvQ7GZ4MZifqpxU7lkhY2KkTW8Hb1Oy
	VahMhOR3cFyvPHYbd5lXmk2DmzJDIBxsyhTUch6BURgMGGe9AYKEqZiKfk3W4cqZUVr0jq5+7Ya
	BsOpSdpr0u4ICEV9Ftlmd/UU9zfDKd19Zpftfa2ASDMT9rjADKbL14WeYRGgSGn4rhTUHAPJ1Xc
	sP193rFRh6DhMXnmlc0Wp/XOz8F/VxTye7QVeDrQDn5EcOxxkcK6zwlPk5ko9YoIiPXCLN1zMck
	Eq2T31FQRm0Uy4/PnSxyyK0R6EyLtDo7IGgJd18hPw6FcNQntuY2BWtRrMbytCINvwBBeqL8nNV
	g05c9Cw1KiLBpFbI5031WxyupDW6Dk809IF2ktmzJGy5rN9Ly6xh2koB7nGa1
X-Received: by 2002:a05:6402:280d:b0:6bd:78a:2fdc with SMTP id 4fb4d7f45d1cf-6d2fcc61975mr7333518a12.5.1798273167413;
        Sat, 26 Dec 2026 00:19:27 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:26 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:08 +0000
Subject: [PATCH 10/15] scsi: ufs: dwc: export CPort connection setup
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-blazer-ufs-v1-10-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
In-Reply-To: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

ufshcd_dwc_connection_setup() is currently static, so external glue
drivers can only reach it through ufshcd_dwc_link_startup_notify().
ufshcd_dwc_connection_setup() also hardcodes an invalid host N_DeviceID
(0) while setting the device's T_PeerDeviceID to 1, the device's own
N_DeviceID.

The upcoming Google Tensor G5 UFS glue driver runs the DesignWare UFS
4.0 host controller with a valid host N_DeviceID (0) and the device's
T_PeerDeviceID set to the host's ID (0). Without direct access to
ufshcd_dwc_connection_setup(), that driver would have to duplicate the
CPort attribute setup.

Export ufshcd_dwc_connection_setup() and parameterize local
N_DEVICEID_VALID and peer T_PEERDEVICEID. Update the existing caller to
keep programming the same attributes as before.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/host/ufshcd-dwc.c | 54 +++++++++++++++++++++++++------------------
 drivers/ufs/host/ufshcd-dwc.h |  1 +
 2 files changed, 32 insertions(+), 23 deletions(-)

diff --git a/drivers/ufs/host/ufshcd-dwc.c b/drivers/ufs/host/ufshcd-dwc.c
index fa6ef641e4c1..26c66da3a076 100644
--- a/drivers/ufs/host/ufshcd-dwc.c
+++ b/drivers/ufs/host/ufshcd-dwc.c
@@ -125,9 +125,29 @@ static int ufshcd_dwc_link_is_up(struct ufs_hba *hba)
 	return 1;
 }
 
+static int ufshcd_dwc_setup_cport(struct ufs_hba *hba, u8 peer,
+				  u32 dev_id, u32 dev_id_valid, u32 peer_dev_id)
+{
+	const struct ufshcd_dme_attr_val attrs[] = {
+		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 0, peer },
+		{ UIC_ARG_MIB(N_DEVICEID), dev_id, peer },
+		{ UIC_ARG_MIB(N_DEVICEID_VALID), dev_id_valid, peer },
+		{ UIC_ARG_MIB(T_PEERDEVICEID), peer_dev_id, peer },
+		{ UIC_ARG_MIB(T_PEERCPORTID), 0, peer },
+		{ UIC_ARG_MIB(T_TRAFFICCLASS), 0, peer },
+		{ UIC_ARG_MIB(T_CPORTFLAGS), 0x6, peer },
+		{ UIC_ARG_MIB(T_CPORTMODE), 1, peer },
+		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 1, peer },
+	};
+
+	return ufshcd_dwc_dme_set_attrs(hba, attrs, ARRAY_SIZE(attrs));
+}
+
 /**
  * ufshcd_dwc_connection_setup() - configure unipro attributes.
  * @hba: pointer to drivers private data
+ * @host_id_valid: mark local N_DeviceID valid and set peer T_PeerDeviceID to
+ *                 the host's N_DeviceID (0) instead of the device's (1)
  *
  * This function configures both the local side (host) and the peer side
  * (device) unipro attributes to establish the connection to application/
@@ -138,31 +158,19 @@ static int ufshcd_dwc_link_is_up(struct ufs_hba *hba)
  *
  * Return: 0 on success non-zero value on failure.
  */
-static int ufshcd_dwc_connection_setup(struct ufs_hba *hba)
+int ufshcd_dwc_connection_setup(struct ufs_hba *hba, bool host_id_valid)
 {
-	static const struct ufshcd_dme_attr_val setup_attrs[] = {
-		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(N_DEVICEID), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(N_DEVICEID_VALID), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(T_PEERDEVICEID), 1, DME_LOCAL },
-		{ UIC_ARG_MIB(T_PEERCPORTID), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(T_TRAFFICCLASS), 0, DME_LOCAL },
-		{ UIC_ARG_MIB(T_CPORTFLAGS), 0x6, DME_LOCAL },
-		{ UIC_ARG_MIB(T_CPORTMODE), 1, DME_LOCAL },
-		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 1, DME_LOCAL },
-		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 0, DME_PEER },
-		{ UIC_ARG_MIB(N_DEVICEID), 1, DME_PEER },
-		{ UIC_ARG_MIB(N_DEVICEID_VALID), 1, DME_PEER },
-		{ UIC_ARG_MIB(T_PEERDEVICEID), 1, DME_PEER },
-		{ UIC_ARG_MIB(T_PEERCPORTID), 0, DME_PEER },
-		{ UIC_ARG_MIB(T_TRAFFICCLASS), 0, DME_PEER },
-		{ UIC_ARG_MIB(T_CPORTFLAGS), 0x6, DME_PEER },
-		{ UIC_ARG_MIB(T_CPORTMODE), 1, DME_PEER },
-		{ UIC_ARG_MIB(T_CONNECTIONSTATE), 1, DME_PEER }
-	};
+	int ret;
+
+	ret = ufshcd_dwc_setup_cport(hba, DME_LOCAL,
+				     0, host_id_valid ? 1 : 0, 1);
+	if (ret)
+		return ret;
 
-	return ufshcd_dwc_dme_set_attrs(hba, setup_attrs, ARRAY_SIZE(setup_attrs));
+	return ufshcd_dwc_setup_cport(hba, DME_PEER,
+				      1, 1, host_id_valid ? 0 : 1);
 }
+EXPORT_SYMBOL_GPL(ufshcd_dwc_connection_setup);
 
 /**
  * ufshcd_dwc_link_startup_notify() - program clock divider.
@@ -191,7 +199,7 @@ int ufshcd_dwc_link_startup_notify(struct ufs_hba *hba,
 			goto out;
 		}
 
-		err = ufshcd_dwc_connection_setup(hba);
+		err = ufshcd_dwc_connection_setup(hba, false);
 		if (err)
 			dev_err(hba->dev, "Connection setup failed (%d)\n",
 									err);
diff --git a/drivers/ufs/host/ufshcd-dwc.h b/drivers/ufs/host/ufshcd-dwc.h
index 708206814900..7d45660d051c 100644
--- a/drivers/ufs/host/ufshcd-dwc.h
+++ b/drivers/ufs/host/ufshcd-dwc.h
@@ -82,6 +82,7 @@ struct ufs_dwc_phy_pair_data {
 	u32 value;
 };
 
+int ufshcd_dwc_connection_setup(struct ufs_hba *hba, bool host_id_valid);
 int ufshcd_dwc_link_startup_notify(struct ufs_hba *hba,
 					enum ufs_notify_change_status status);
 int ufshcd_dwc_dme_set_attrs(struct ufs_hba *hba,

-- 
2.98.0.rc2.307.g244b56dba8-goog

