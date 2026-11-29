Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30610606A31C
	for <linuxppc-dev@archiver.kernel.org>; Sun, 29 Nov 2026 12:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbszWd0v
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jcn8d2TTRz2yLY;
	Sun, 29 Nov 2026 23:51:29 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1795956689;
	cv=none; b=WqKdc9Ah4l9K0eqUbk5Tfg0X2zgOR3KX4w+iz5A4YhWOOGPhsDWmThwWFJ/kGIrHxdHEmETGTMqBvQCUun2H9iyj/4p7XkzEBpX8WF5gZwq+NHzkXeVNj1YOy8KOQg+TyxOkK1U31oYSomX6O4Tc5GIOl5inW4Y0msjq1WCpruPLjW33ngGzRBVO0SFTXW5Rc3VY5VC6spBOmwD+D8RTHKxXnv8TjNqJLG1/4E6yGlJ/3bqb7tKY44hTDrDUYmpkpl4B+iCzibB3J81mtXd49euIEMa3E6dnX9k+zRIftvfRKpZkI6WTBpS2vF6LEqNws0Gf0RvFSlu7aXf/7Wm4dg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1795956689; c=relaxed/relaxed;
	bh=WAm20ebaevTxa6wyIRlzT8uZBDCX1wfc9I26y7AbmAc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=c3qkAQBTKdJE1l1n6JGLaq9KHbMb7D39uaSHEra6XZ902vjEvb8frOhnt2TQEUI7R5ZxE7iATp9ko8aP8u0oMuAGG9cMzpF4tYBZXXhcDOMK3t2ZzkWX7829ZSj7ZjuIu0oGvBkNuxxNbyoBWHgdZeqRARbQLKTvbArstpd1mASkv6MGU2nbmSq+S5S+20TwGWF7FcHDCc3fJwdtnyohVhqp3i9MWWOA9OMY/SQKroEEQiS7okTW7mhcdTVSTzNJ135eKSjIED27/SE+L/q0hK8dZQeDIstCjMpl/h6VKNgWh1lCb/i2vmSHiNbNBuMirl0BWTYExw1LXNOQ5aHqtw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbszWd0v; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbszWd0v;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jcn8c5p25z2yKn
	for <linuxppc-dev@lists.ozlabs.org>; Sun, 29 Nov 2026 23:51:28 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 52F184195F;
	Sun, 29 Nov 2026 12:51:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C33511F000C1;
	Sun, 29 Nov 2026 12:51:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795956687;
	bh=WAm20ebaevTxa6wyIRlzT8uZBDCX1wfc9I26y7AbmAc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RbszWd0voEodGDIG3EnVmIkLodgh6q+fLyTMC0+Jk0opra3Jn6UQzB/dSGV6LwEOk
	 1iMSU135hUrbnnKi6M2CBlQSvQZZdX9N30r4sSJRXwRabm6AccCRHqYRNlExCmc+yb
	 wflzDUUMrYQAbqjn69xMnXdwuZdlMVsfrozIi1Ylv6SvXbG1znIPXCx1HhwNsUhQnZ
	 qFoXbDt6l9E5wwZ8kKpV1xjGAcgZ+sCiphw5GgayuzHM3mVelY5t2SvtFkfVUddNns
	 tgnL3aehk87sLrIhpbDaksyC9K3owwJ8T7P3cTFZ2ajqwxWefwSe5BKrwPIh+yRrnz
	 2NCDX8ReNaedg==
From: Thorsten Blum <blum@kernel.org>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	Jean Delvare <khali@linux-fr.org>
Cc: linuxppc-dev@lists.ozlabs.org,
	Thorsten Blum <blum@kernel.org>
Subject: [PATCH 3/3] macintosh/windfarm: Return -ENOMEM on LM75 allocation failure
Date: Sun, 29 Nov 2026 13:50:40 +0100
Message-ID: <20261129125037.1173191-8-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129125037.1173191-5-blum@kernel.org>
References: <20261129125037.1173191-5-blum@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=764; i=blum@kernel.org; h=from:subject; bh=rFnNIMGFSakefG3FtriKVr00UrIpumoDX/lKtDzELlc=; b=owGbwMvMwCUWt7pQ4caZUj3G02pJDNk88ktKwgqnMMhs/H5h+232iV/erCl4/WSXUO7CZ5ce6 T/fc6HlWkcpC4MYF4OsmCLLg1k/ZviW1lRuMonYCTOHlQlkCAMXpwBM5E8Sw39np3uR8V//fGz4 tU1plWKbScpp62oR3bC1r/rK/EK/bcpl+J/IVpLQa62wjVNF44bH+uMTVAUV/d/9dpjKweC85tp 6e14A
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Return -ENOMEM instead of -ENODEV when kzalloc_obj() fails in
wf_lm75_probe().

Fixes: 351ca3e31197 ("windfarm: Convert to new-style i2c drivers")
Signed-off-by: Thorsten Blum <blum@kernel.org>
---
 drivers/macintosh/windfarm_lm75_sensor.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/macintosh/windfarm_lm75_sensor.c b/drivers/macintosh/windfarm_lm75_sensor.c
index 128e9944429a..ad74182242d8 100644
--- a/drivers/macintosh/windfarm_lm75_sensor.c
+++ b/drivers/macintosh/windfarm_lm75_sensor.c
@@ -132,7 +132,7 @@ static int wf_lm75_probe(struct i2c_client *client)
 
 	lm = kzalloc_obj(struct wf_lm75_sensor);
 	if (lm == NULL)
-		return -ENODEV;
+		return -ENOMEM;
 
 	lm->inited = 0;
 	lm->ds1775 = ds1775;

