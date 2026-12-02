Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249169;
	b=QDVS3VG2cvkB1Q8kAOV/eZHu7pFIo55ThZNxAtOMWEjdX0Uzx7YpnaI+RNNJKr2DN027
	 4fE3yNrie7xHGoTtoQgQKmY+9p0F+MzpWrk5qvpAT6Pl8AzPyq7vvsow4Yeb9d8CbIn/U
	 QDv6Vsl2OPoy4YsrU9w8lz6LL5fzYdXm+1YxiuRqDRVSmFNSmTWHI3oyGujniU+ZR+vS9
	 GC1TjnLQepdZ/qs/wy/Mu9m9PYhSnOHifYukpyQ0iaTqr4m0pETfTTGNhdTrwx8B4X4/l
	 sT9AK05VqZXq2RSjmqdIYDETa2jrmVlodtfWKmH5lG4e4mzuFx0f8ODm8PbnYqvu/Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249169;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+HUxNxkzWy2tvKeuBb+0ZF565FrET/SlnjxBEah1OV4=;
	b=zruqxpl3ucAPEfBigf8Hl0j5a/mNdsWs4sV8qd+MtQcAZsB8GkI5LYZJhq/g49k6WyRC
	 mY3UM3Agh1+PanxOP0jXju8CBOimSpT1gdjWKuN3ZlOthvisxZKaHio95eQhwzV/QSRh2
	 HNnPr+OFSpZXVkhMp9Rq1sEwGBqOjlKsjfwTQRz6Hf9Oh/upGt8wWaDVk/88SOevjme7u
	 /+0D9rlSVBXI2qMGaX6ZC4MjccP+dUQIPUuRLfKTsF7KUyM5T47gAIrt524DbD9CFTcAC
	 m5GeJtYY378kGQGe3bgLJijDNssuTj6G+pil9skrln126SOVqYg/WxDXavutsW1RSXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPQHaYag;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA1F606A332;
	Wed,  2 Dec 2026 22:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPQHaYag
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9C991F008A0;
	Wed,  2 Dec 2026 22:06:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796249168;
	bh=+HUxNxkzWy2tvKeuBb+0ZF565FrET/SlnjxBEah1OV4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gPQHaYagdhuVDh7rceqH3ZPmVWOToeSTeoZ8ctjxvA8rVYjUiOR5TSeGMPT4Pz7yR
	 qHUJE7jezY/caVFZlmzl8Lm7PhTdrahLmEMr3VesFJ1TIhf9UdSNNOGVXsOMfJYdYD
	 cRCVzzPvwDLKN3MXcnJCsgm/AnFZycTI38Cp2BTBkf+1L/4Hk0mgONFP1DAXX8/iJ6
	 C4c9wJRO5cL3nQujXOqFv8/EM3W7oJmAvPHtgqE06+3YDM+IQj3kA/b95CyWG9nr0l
	 7EtYMAVDitLELhnZVckkKa3LurMPqRYfW6TUoakmplAG/lDmLAYxSUB/xSrVP3cl2f
	 ZPWdE22vptSVA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Georgi Djakov <djakov@kernel.org>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-scsi@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v4 00/12] Add initial support for Qualcomm Halliday and Samsung Galaxy XR
Date: Wed,  2 Dec 2026 16:05:53 -0600
Message-ID: <179624915638.215017.8843952533107463154.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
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


On Mon, 30 Nov 2026 13:46:14 +0000, Stanislav Aleksandrov wrote:
> This series introduces initial Devicetree support for the Qualcomm Halliday
> (SXR2250P / Snapdragon XR2+ Gen 2) and the Samsung Galaxy XR headset
> (board compatibles "samsung,xrvst2-rev22" and "samsung,xrvst2-rev25").
> 
> With this DT and the driver series, the headset boots to an initramfs
> with a shell over USB NCM.
> 
> [...]

Applied, thanks!

[08/12] dt-bindings: firmware: qcom,scm: Document Halliday SCM
        commit: 56215dd70c784aab4d18642fc12f78f214216759

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
