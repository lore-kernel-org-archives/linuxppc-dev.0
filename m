Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88785606A31D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  9 Dec 2026 11:25:00 +0000 (UTC)
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jktmC07vsz2ykn;
	Wed, 09 Dec 2026 22:24:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796815498;
	cv=none; b=LLl+NdKXDP72HPSc4TElmXzglpRH2eSgxlboUheG167YHE83NShwFtgORx2M6rShf9SYZymjSKKQYPunLJp7W+H3OpqDf31Z1qbqcv8eUv0lKu8dJQg0Ecc4HznFZ/ZJie1oMcF0UzT4RtArkSnNFTS0aua372Ara9j2pkI8Bu54jVIhJkLde+NFOAsFV0FxvbHzcXXDXZOSaU1TRD0Se5KfD/gcBvrNJgI8+svQM6JkqunDFbE43FCwy60aCPtAminJkjMwLiI7Xeqg+1GWpkCqzUZFtCAz8mahG0QkxKh4hKb/u7KhxswgO3N6fanLTVrexEn3+McJ4VWxjAG+cw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796815498; c=relaxed/relaxed;
	bh=gJd9l4jbhae9tBr7DUlM2wPxG94HWtontSGnsvjBNis=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=GaoC3CN/wy1vs5cCCp61Y1a0Q5P2eCb6BsOcR+LPZiNVdf72e2uvuKa9dQa/Xi1uzPqUEa+TEF0kHHjv6ltCmyScNNsCTufzNgGtxqPigIoROIQZ5OG8wQR+2QDnc3iaEdP5tC49PmmRyl/AwNkshdqrU0b9qyytFJZZV21/0QD5OW2PkjrCE+3Tt36DQ+AmwFDWVZdEZg4qn4Xyl406JAD4R0J98al1KJXg4+sSt6V6rtAxp+2dx+PzTFrvV7gGrMRhitFY9KzdkSPeqVv5ydJacHkItdnyWqA9uFGgRJXL3Q6pqQ3d+7l4ENWCdgyftvhcGomECe1rnI7NdQ3VQw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.qualcomm.com; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=srs0=rilc=j4=oss.qualcomm.com=manivannan.sadhasivam@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=fail (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=srs0=rilc=j4=oss.qualcomm.com=manivannan.sadhasivam@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jktm90l1Kz2y7W
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 22:24:56 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 34085609F5;
	Wed,  9 Dec 2026 11:24:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E479D1F0092B;
	Wed,  9 Dec 2026 11:24:50 +0000 (UTC)
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH] PCI: dwc: Check the pme_turn_off callback return value
From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
To: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Frank Li <Frank.li@oss.nxp.com>, Bjorn Helgaas <bhelgaas@google.com>, 
 Manivannan Sadhasivam <mani@kernel.org>, linux-pci@vger.kernel.org, 
 imx@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-rockchip@lists.infradead.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <fc0d091f-2791-4078-a986-7626b239aa02@rock-chips.com>
References: <20261111041821.2259326-1-shawn.lin@rock-chips.com>
 <avUrzss_VTn5m3I3@SMW015318>
 <fc0d091f-2791-4078-a986-7626b239aa02@rock-chips.com>
Date: Wed, 09 Dec 2026 16:54:46 +0530
Message-Id: <179681548681.82809.7733954791754295436.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1629;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=Z/mNhu+L++h4+e+52G3GZD9wsfv+XgaWS8+iBFCVwTk=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrGTqBspeQtotumVypcGgzvKJMqhiLd7dNIbEpe
 qZ0ffxPjAaJATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaxk6gQAKCRBVnxHm/pHO
 9bwIB/4oPafmAXlB4i5PPvjsnENRlBC1+Qro5imjo0BfAYZ+znb2NCXg8eqPx+R1IaHnSf6onlp
 bjifgOYODA6IPbfUEPVbe5esxE/wUehejCwt7ZWaUv4slfS9dGv+bXt8+fv/jay7xi7WzBW6393
 /jr2Gwutp/4kOZIWT1QUE42zBLovAIm6OauTh/H46yL4HBqtPdT1Vl6WIkuXF/5+/1roNArU0gl
 NKbijNGo/qt50BNG2nxUUOzLjo8d0eSssQXEkgzb0vtNhGjDUOwf0OYy38R0n9sGrjeNk+uEYkM
 TqyZfm7r4iHrzX0LaDUqvf+xJB+XJMi12Z28PdZJxR2gqfcb
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-12 15:09 +0800, Shawn Lin wrote:
> Hi Frank,
> 
> 在 2026/11/12 星期四 11:00, Frank Li 写道:
> > On Wed, Nov 11, 2026 at 12:18:21PM +0800, Shawn Lin wrote:
> >> dw_pcie_suspend_noirq() invokes the optional host ->pme_turn_off()
> >> callback but ignores its result, so a platform that fails to send
> >> PME_Turn_Off still has the link brought down as if the handshake had
> >> completed.
> >>
> >> Turn the callback into an int returning function and propagate its
> >> error from dw_pcie_suspend_noirq(), matching how the generic
> >> dw_pcie_pme_turn_off() path is already handled.
> >>
> >> All existing implementations return 0 except:
> >>    - the Layerscape PF LUT variant, which now returns -ETIMEDOUT when
> >>      the PME_Turn_Off handshake does not complete instead of only
> >>      logging it;
> >>    - the Rockchip host, which now returns an error only when
> >>      PME_Turn_Off could not be sent at all.
> > 
> > I remember first version it is return int.
> > 
> > How do you know PME_Turn_off have not sent out at all?  I remember spec
> > require continue after timeout.
> > 
> 
> I don't know whether other dwc instances could check it, but there is a
> dedicated register for Rockchip one to know if the PME_Turn_off is sent
> successfully or not.
> 

Spec doesn't mention anything about how to handle the failure to broadcast
PME_Turn_off message. But since dw_pcie_pme_turn_off() is already aborting
suspend if it fails to broadcast PME_Turn_off, we can do the same for
controllers like Rockchip.

So this patch is logically correct IMO.

- Mani



