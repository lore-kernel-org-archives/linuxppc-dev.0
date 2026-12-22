Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C229B606A31A
	for <linuxppc-dev@archiver.kernel.org>; Tue, 22 Dec 2026 13:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vanilla.pl header.i=@vanilla.pl header.a=rsa-sha256 header.s=dkim header.b=DdjRhi5t
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jtxD23zpGz3bh4;
	Wed, 23 Dec 2026 00:43:30 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=46.242.233.76
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797901749;
	cv=none; b=ZlzSCAtmu6UIop1Z97rhgG/z75K0aMOP9DQEeDvuXnVldACfGwXJd3Pz6Vm0+E0g/bnkZuO0F75MrkpTmE8wqFrt9rhInXuqjNZIjcaBG84PstIW6f8yf5zLeSLBME7eP4zQB94R+ENRs/IbMq4+6b2dP3an2+RJGTlRpAgD7rDBxFje8aU/9iWYEnLHUDSLkl6vdOppTSp8qD/qbg6X2BvepbwFPXIXXfqWsOhQ66SJyOkoP6TVYVyH1K3uS9MK+erkFsaLazSz8BqffkS0wjinkSDGwXvgP/WhD/4GUBaplL8KBKYPNwLeEIm41DO7WMbk62mXR2thfG94N9Neog==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797901749; c=relaxed/relaxed;
	bh=c3EMEj11wgapoNtEW4tprBMhNL2SAW8eqB0bKJmFRGc=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=We4glTMNIJcjlwqQojrB2ZVI2qakPwAVgtW2+uOnv4DaR/pWIlwdRBZHZTy4DGIH6YNouE3j8wJTnuF5etP7HcQBQAACImNgaXI353H0obn5Jlq+5oku/VQYQhZNt2LUaGJ3hOzNtR6NvNt7M1dex3MaL+f4GRO0ixI90g3fG5g8ocSw7gaAxd0CyVuvhRWSY6lzMtKzrWKQyHwcvYCvX/6Whu+LDa3mY/4+4H099SJ36w2ks2IXoJdpz7U5r4PuM7o4+LvQBqQmiPPahCEoBylgLF7UbMiJmcSTz3kfTTaMe5+MfPl1zcXmL7n2K5IMTPFS+kEODgQaVHG1xkDh1g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=vanilla.pl; dkim=pass (2048-bit key; unprotected) header.d=vanilla.pl header.i=@vanilla.pl header.a=rsa-sha256 header.s=dkim header.b=DdjRhi5t; dkim-atps=neutral; spf=pass (client-ip=46.242.233.76; helo=cloudserver3328023-3328054.online.pro; envelope-from=marek@vanilla.pl; receiver=lists.ozlabs.org) smtp.mailfrom=vanilla.pl
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=vanilla.pl
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=vanilla.pl header.i=@vanilla.pl header.a=rsa-sha256 header.s=dkim header.b=DdjRhi5t;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=vanilla.pl (client-ip=46.242.233.76; helo=cloudserver3328023-3328054.online.pro; envelope-from=marek@vanilla.pl; receiver=lists.ozlabs.org)
X-Greylist: delayed 3703 seconds by postgrey-1.37 at boromir; Tue, 22 Dec 2026 12:09:06 AEDT
Received: from cloudserver3328023-3328054.online.pro (cloudserver3328023-3328054.online.pro [46.242.233.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jtcTZ5N7zz2yQl
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 22 Dec 2026 12:09:05 +1100 (AEDT)
Received: from op-sv042.home.net.pl (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by outbound.mx (Postfix) with ESMTPS id 925CD260AC4;
	Tue, 22 Dec 2026 01:07:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=vanilla.pl; s=dkim;
	t=1797898032; bh=ybfzHaTqtuLYKFBPDvJjFE0tz1CXNlqe29qqPfgfLX0=;
	h=From:To:Cc:Subject:Date;
	b=DdjRhi5t0JhNSTlGiEGEf0yMY33NV6wxWXiozr9UWGwd5xf0ky/E4kyEJU7Oj4AOU
	 CgeP/nA6ZYuPUKCMPsWtM9O3ICa5jZzRThDPTyWEZlRdwneIu6oi9++iQGywlLo42h
	 jhs1pG3zuoFSCO/aObzsbFZy1y/SHotY850Urrh3ajdnrIsDrGspnKHf4AoOcgXIUR
	 +7BkHASlXy56BBrgWAS510tPRO+AZZD7f2+GrhkOljVB1W+gbBSvK/j6YX/2+5Lus6
	 +KGONOusaA5c6OzmhNww+cz+L8WuYpjPxpRB1eG14B+zKUn3VbTmGhnbSJ8CrxA+I0
	 vXyY0rmGjCQXw==
Received: from pandora.vanilla.pl (77-236-26-111.static.play.pl [77.236.26.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by cloudserver3328023-3328054.online.pro (Postfix) with ESMTPSA id 6FFF9260A5F;
	Tue, 22 Dec 2026 01:07:11 +0100 (CET)
From: Marek Figielski <marek@vanilla.pl>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org
Cc: Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org
Subject: [PATCH] powerpc: dts: pq3-etsec2-2: fix TBIPA address of the eTSEC3 MDIO node
Date: Tue, 22 Dec 2026 01:07:02 +0100
Message-ID: <20261222000702.17279-1-marek@vanilla.pl>
X-Mailer: git-send-email 2.53.0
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
Content-Transfer-Encoding: 8bit
X-CLIENT-IP: 77.236.26.111
X-CLIENT-HOSTNAME: 77-236-26-111.static.play.pl
X-VADE-SPAMSTATE: clean
X-VADE-SPAMCAUSE: dmFkZTE4B3H6mx/PWRBAbJQpjFRUyAkNXtYYC9Jl9edyoqfaIR2QMjrH1mQ7CMgZV6v7nBFcxglKYEJLaj1sOzkmSdGdU0vjG6/xD3+8NDHspXBGNj25yI3NXeuABQoOpg+ov+qFWYKK63kSi8SLUVo82fi/eAdUHGO/l7vAyPbeORmH6R+vU+BM2s+HgiDsorD5BxyJ7/PqVSYw66J2biAFFfM86YZUJy3SlpoaoU475qBXtpYRaAEW9iUhyrdIuRJK/QYrNlmUp/J1wWaayiml88KtEP2k/DJAlm3IuKwZkHZzizpm/ms79roc8aJli4vJIG8h9ysJBmIYxFy7Vjw5tWgjZ3onQcGqayiLqL+LT6v47XC86waYUDrcbfr72Ct2hre7MKwfMCYXOqNtphoFFHyj5q1oqM7gmF5RnfAK/YYuvylvHm/EAXHxYcFD8mc8la50Dg7mLsk6pIrZUUZzGnvzQWGtEHP/In18DXcUuL4mnjgFip+fBFL/a+6T+/inPM2NLRsvfVufjKPjTrLUWtS6uqQerH4VnowFRzSlvJod4wA/rty6+klx29US38Dn5vWBNZb/NMZqJ5y81niHH2uypEAUg4rsbJjV+bOBTwFysXHw5dd6YkZ4DMtHJ/rUhYplqv05Lrwzd1J3uLjyy/o+sKylV8TNKEOC6weJEm6Q5g
X-DCC--Metrics: op-sv042.home.net.pl 1024; Body=12 Fuz1=12 Fuz2=12
X-purgate-type: clean
X-purgate-Ad: Categorized by eleven eXpurgate (R) https://www.eleven.de
X-purgate: This mail is considered clean (visit https://www.eleven.de for further information)
X-purgate: clean
X-purgate-size: 1846
X-purgate-ID: 152494::1797898032-00FF8235-DE2C6590/0/0
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The second reg entry of an fsl,etsec2-tbi MDIO node is the TBIPA
register of the eTSEC the MDIO block belongs to (eTSEC base + 0x30).
set_tbipa() in fsl_pq_mdio maps it and writes the TBI PHY address into
it. pq3-etsec2-0.dtsi and pq3-etsec2-1.dtsi use 0xb0030 and 0xb1030 for
eTSEC1 (0xb0000) and eTSEC2 (0xb1000), but pq3-etsec2-2.dtsi uses
0xb1030 for eTSEC3 (0xb2000) as well. The TBI address of eTSEC3 is
therefore written into the TBIPA of eTSEC2, and the TBIPA of eTSEC3
keeps whatever the boot loader left in it.

The boards in the tree that include this file use the same TBI address
for eTSEC2 and eTSEC3, so the stray write does no harm there, and
eTSEC3 relies on the boot loader having set its TBIPA. A board with
different TBI addresses would have eTSEC2's TBIPA overwritten, and
eTSEC3's TBI PHY could sit at another address than its tbi-handle
points to.

Use the TBIPA of eTSEC3, 0xb2030.

Tested on an HPE MSM720 (P1020) with eTSEC2 and eTSEC3 in SGMII mode
and both TBI PHYs at 0x1f, where the board DTS sets this reg to 0xb2030
(the value the vendor's own DTS uses): both SGMII links work.

Fixes: 56525200009d ("powerpc/85xx: create dts components to build up an SoC")
Signed-off-by: Marek Figielski <marek@vanilla.pl>
---
 arch/powerpc/boot/dts/fsl/pq3-etsec2-2.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/powerpc/boot/dts/fsl/pq3-etsec2-2.dtsi b/arch/powerpc/boot/dts/fsl/pq3-etsec2-2.dtsi
index cd7c318ab..55f82ce91 100644
--- a/arch/powerpc/boot/dts/fsl/pq3-etsec2-2.dtsi
+++ b/arch/powerpc/boot/dts/fsl/pq3-etsec2-2.dtsi
@@ -36,7 +36,7 @@ mdio@26000 {
 	#address-cells = <1>;
 	#size-cells = <0>;
 	compatible = "fsl,etsec2-tbi";
-	reg = <0x26000 0x1000 0xb1030 0x4>;
+	reg = <0x26000 0x1000 0xb2030 0x4>;
 };
 
 ethernet@b2000 {
-- 
2.47.3


