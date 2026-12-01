Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C116A606A689
	for <linuxppc-dev@archiver.kernel.org>; Tue,  1 Dec 2026 12:46:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YAoGzarj
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jf0y33MDQz3cBP;
	Tue, 01 Dec 2026 23:46:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1234"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796129195;
	cv=none; b=cWg+9RtMwCCpJIP1AuP+l6fQCblkgSZ5o96hNIDdHQIz/Un9SyzB2Frlcm1n+lGSbvxPahji942Do6rNL+XCqaYQrQp9+cdmQbgOtBRsLoqvfWhh98brfhAk66WgjAKDWjIn8lFuJtSKjk4pUGMgSWfmAJIi5TrW4Xi33xRyXfECdWyuQU1b5YCKlb5ya7iVRgzfXtHkstfQ0Kcfr4KNUoELMperPuUO5oPadoq4DWIKhTn8ToVZ12rrKDJP72sd2a0vghtvUSGP3bL9u7buWFc1ilme/2p4sDKMpk9lvJZcKKFve8h5ir1kr+OKZvRJ4pFBvM6+pWkn//ZD9P6Wkg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796129195; c=relaxed/relaxed;
	bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=LKzjbqDzQUgOKtdc2xhyXCK72ZeMIqNMgYK8Asy/HXh96ewHCcFRACsR3VAzCXoyoCfk/Lh4N1NPX0RsPYxb49/3KUuB+NoPA6UgKHOfd0zc/w0s9mL149JUwEBjjFG5q0z+XkTWvZv1IGEcqHA9FE6cBzf9eyHFtZXqBJBNNcmv67JtwO/f3lkNBTuPMPNazuPz3340Kx1NSl7hGNWCWob0BZX+3YoXijR0qnlebj07g4LdQAPKAOwiy6muu/waKlfsk1eR+m9fFuQBXG+ws1xlQABJ9DWmGlmwsOH7wQ+7G2TsLF/efJKmMjnqXZiiBl08sTkeJ+zOM6gYx7LzmQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YAoGzarj; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1234; helo=mail-dl1-x1234.google.com; envelope-from=sreekuttan2156239@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YAoGzarj;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1234; helo=mail-dl1-x1234.google.com; envelope-from=sreekuttan2156239@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1234.google.com (mail-dl1-x1234.google.com [IPv6:2607:f8b0:4864:20::1234])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jf0y20mDsz3blk
	for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 23:46:33 +1100 (AEDT)
Received: by mail-dl1-x1234.google.com with SMTP id a92af1059eb24-1b5b93bdc2dso2408450c88.0
        for <linuxppc-dev@lists.ozlabs.org>; Tue, 01 Dec 2026 04:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796129191; x=1796733991; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=YAoGzarj89kLEYj84d7LDpIcpi33oec4Sj57h2F7kthP94PClgOnU/i0XzY1HI6EEL
         914JHOCsxLZJ0a7dk+cjSsb9WbTas8cQTMyOYLj75nSYw4EfL88n8vhi92bJn8Ax/r0u
         s18fi/Vl2r23rSUj7o92/xEJ2YD1LJ6Kcsbh8CJOGClKuRKMG95KTDqVOZ8N+tmfkSTU
         QMvkv0ZwLPe4XKFj8jEY0BScmG3Amh/H0zxQhsIbJ6sEaIbr4le9ZtFGJjyD+waz8cwK
         2wr6ZAZImiaFqakJgBwBB/TJ237NcGrn0Vop/dUtpxo+YjcWwboER79rWGT8DGHErkXk
         F+VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129191; x=1796733991;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yKYud9p8+aP8cT7V12zkUbmCop1ErkdHEczU+hWaU/k=;
        b=lDRftBlr5thD1SVQvfl6xc0OAemhz8ewJrTMiHPR7F9xghlmzPPMQybzy9mvPy3bkd
         0u0oUeJaDgwS2e/x8UrpvS/5TNLP8ZKDxb5rhG2aKRVaS7t4+fl3EOo6TaBw/w4B8pQo
         3Xm/7OGVZ34S1GKi9QlmQPqt744wHojwG+Wu1qCTQSa1S4Xl9KxqTZrGsvg9LVb79vEo
         /2vTuauD0YQOX1dzLfeaByN6lq/JEKGDjv8ul4RNYZPI8Gtv5HY1wqPtS2uPylXsoHmI
         KjBKfwMtpNDPf4fPnm+FSVk6Ot1Myz0LBR6+SZIQamjnh4xqoNT541s53gGt2pEIs9Q9
         Q5IQ==
X-Forwarded-Encrypted: i=1; AL+hErEYUiUqoiKHEj9n/V5ZLQIR6cSbVHnKsb4JL+CIeMlOglAa588Qdik6Ej8SGPQ6/xK0HzMRtLawkNSMw14=@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/jaS/WPa9hhQW/p0lOCOUVfLNkY+zbAGRSQsrwIwR9SKmJ+acm
	MWGf6LUUuWcHySwQ/f2coHBDtogbwH9n6LOSNYrWlUmktmv6maE+5082
X-Gm-Gg: AZFdTZec9rlMSJAnD9EGaZieQUW3OyeQnDswbo6plDF08aaQLxzkQ+CvD+f5DjS10DL
	xVr3PzH9Vi83UEX4aNVAbjo3K5xDUnVmmf395NO5/YB4orUAz5Ng7jyksxqCi3Bew1T1bPjbiIX
	WHlWfB0bCRDOUJJbOlRFjFnEdtDrmNY2OcODDDo0xYWrW2ZnVAL3h9YusZ6q7R0jzEeJkyJr69W
	UK4PK4lXcIrtSF3X7ZnU7YHtMWdBXiNuDZ32Wa5DWJTnmhrPhP2bIQ2jbHYPDLGd53VF93xccJv
	j2vNquXmEk5/OjEUd5lBfDiY6MztRQO3mvJ2GI7zWSEfB1L21ujOqEipHYS/k+NHNF1SpbzLJ+g
	8/1zL3ao7zmXO+4M258Nrjl+FSa379oE2nAGvGDW/ghN+Cus5OoXL/xWnuhy+rO7oaZp63HBH4f
	O2XEXR/NUxte2yzRCKXRYZNX0r6Ab8JRkr3dqymgYHH4wL3T0LR63NlJ/E8Y6Ei+2430mex9Dyu
	6buuy2IxIDQ2ecLeYmt9QkfnIY2p8JWhC3vpcscvBIH4CTy8DIOcHGl7lG8DfFga2E/UbfUpVKX
	8mT9aKqiDOw9imu/U7BxchvfDmT0JRshZz0Vvd/mErx1dp2XqLN8QQ==
X-Received: by 2002:a05:7022:282:20b0:1b5:bcb7:2176 with SMTP id a92af1059eb24-1b5bcb72228mr1913590c88.16.1796129190644;
        Tue, 01 Dec 2026 04:46:30 -0800 (PST)
Received: from localhost.localdomain ([103.177.252.234])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm84282918c88.1.2026.12.01.04.46.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:46:30 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: tiwai@suse.de
Cc: johannes@sipsolutions.net,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	perex@perex.cz,
	sreekuttan2156239@gmail.com
Subject: Re: [PATCH] ALSA: aoa: Return ENODEV when no sound card is available
Date: Tue,  1 Dec 2026 12:45:59 +0000
Message-ID: <20261201124559.2996-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <87h5gx1lyz.wl-tiwai@suse.de>
References: <87h5gx1lyz.wl-tiwai@suse.de>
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Thanks for applying the patch!

Best regards,
Sreeraj

