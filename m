Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55921606A31D
	for <linuxppc-dev@archiver.kernel.org>; Mon,  7 Dec 2026 11:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5mxjvOd
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjgGl0NJ6z2yPR;
	Mon, 07 Dec 2026 22:43:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::102f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796643823;
	cv=none; b=HjslYudnjb4T7DvQznGwM1ijgmnuuKn0AqoUMGyBGf7cX6FsWAwOVArumIY59JqxPFa7KW09AH9GzD1JurcLfo37Cxk/taEOn3XGPcZn17p/eyCIKWkByW9qg6GixYNqhsodaOpyN22WMFLYBCt/06co+sxPW/GJdEo/jmxtMTPl6/XtN3vJxMmZkt5O1htzJYuApH6V6d2dRZXZbw8GjU0/lCSEZLzh7nd+4ADU1ciSUkWxu4Q3CcEylj3GSB4ODhndUehOe8VMBV4QO8HMvP6cBl4UmWfL7Y+miUjs0jyQH+zUDkVj4mJ+YKku5X1aNA1M1Ql0vCoJpvTS5gA55w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796643823; c=relaxed/relaxed;
	bh=bli+Sm/dTqdfOHdiNaq7bWhuNH3sFTgrckfs38aXmto=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=GKe9IJmFafqbG6f38l34wPA1cioVRGbCXjcpGQUlCWMkU3E4kY0lunHH1OkqDJBN3jKSXns+AV7bDYylGh88M74K0mG5BYPYDdg7dnOYhAv3lg2rYavGHOJ6UncZ85dL+BpkqtyYTWQKozs9tkVB4ZgHyVsZ9s5n5owO6R/lLi5CCowL/xREJ8ax/QVTmRlOdUnOnFOYaCzwR4Dqu4dIUdbhsqfGgLINRj7FvDOqEhwmhPE+qIULGaAsbPOWSle1PEJ/FQjcTRJcioBupdcCY8PYZTkXvmlzMSYoZY6JB6ECJlJTUn7WrNKzEyzaavV+Uso8fjNl5dHrGgTmSK131w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5mxjvOd; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::102f; helo=mail-pj1-x102f.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V5mxjvOd;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::102f; helo=mail-pj1-x102f.google.com; envelope-from=phucduc.bui@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pj1-x102f.google.com (mail-pj1-x102f.google.com [IPv6:2607:f8b0:4864:20::102f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjgGk2SDkz2xjN
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 22:43:42 +1100 (AEDT)
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso1157634a91.1
        for <linuxppc-dev@lists.ozlabs.org>; Mon, 07 Dec 2026 03:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796643820; x=1797248620; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bli+Sm/dTqdfOHdiNaq7bWhuNH3sFTgrckfs38aXmto=;
        b=V5mxjvOdj68o0DWS8Pz+3WJlayCHtw8hlOxI8a+5LZU8NbNFbWmiKQswLM+BViydca
         CHs6qQksAwynoCjAmIoSEjAzz7pwzsnHU5OJpaH5hE+ecxa1aqthEijvs30ivCgVjv8z
         DKopEBxypuF5YgukdiG4ckujzUSh37lS9wBth6IJ5vCe/DQ/nmn42fIiRiCAJSONfwGd
         zQq/t4FJa3OAIZqARATFaEtMa9sF/0VDf+nPySgx+APWdMQ1ODxBFO1LkG8DJGah2qNQ
         /Lr6cOa/ppEdNlTjFV1OB2Ft67u2BpvfuuZGiCHQML01OC6TXu5gbpTBS1JYK/FxUWAJ
         vEXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643820; x=1797248620;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bli+Sm/dTqdfOHdiNaq7bWhuNH3sFTgrckfs38aXmto=;
        b=fpsXm5+8AS+ibcV1o3pmD3VguCjwQ9nTGEixIn7OtUInynZMkAm/B50erfbKKXg2/M
         UJTkS6hb35yXFY92EFXaNbUQ6/HnXlP9bJYNk3GogmZS9IRilCU93JX2RORKUfr/4KJ1
         n47nd15XmOVTrMt2BBfMPdsOP0G7Z4TXqHdREDaszr6BSLozUi1M1xvCUXaL8QS1jM4t
         wQKUsQhy8xigGktrvBum8ca2Py0wPtVLPEcDmMQ0cjpcS6QLcHvsSmYJC72DTs5jpFkQ
         3JTZCURKqO7Y9Zm8xhPlmKdlzbh+OChj+jjI6/ZZ/mzUwHT403yfBgDMgzU7AtaCgYYa
         4K3Q==
X-Forwarded-Encrypted: i=1; AL+hErFFQ8EIy2IO4YQQHAOIDXwQ8p+7m14bumVAVgqB+HOOQ5/urvvcV1cM05M7OnDhRlYvHKwhzb0HYNSBxaA=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEqXaIar7h9L/b14VeM8t89XJIrCmoIysOlylipYWgHALbngXlU
	3Y5GqwSMyZZdT5xHd9E3ObUHPQKYAL3GH4KAQd/Bik/XrbyNuDB4u7cm
X-Gm-Gg: AZFdTZe+WHOXHuTXdlQ0dVluo2uV2gg8kBnyATdqmrxMZR0oxvFMCvEcJzID60q2Hok
	zerW6gLJVnhgPBY40c+IEOOd6zB5VRkHbsMImaAo8ffPZTwpKIxyFd3MFsr1KhgLedhfdhxUube
	JiLre0YbyEPv2NuLG3pS81DY8ZMyja1uYU8wl9CDFFboph4RNdEdV2WcBhPBnWNmEVU6GOjEJFp
	KIprSQVkdtjdQF+qq829fuhrnt9hzOir1bsXfz9znfw+BOqS2sNY4txCytrUVyywBi/0BUio2Nt
	bpWV6fil2ohPytxL4UUfIToyACXspEAJ/3WM0fqMoM4qYmFxxMpXQJeZqsk5VI4pZK91MCo1Ovy
	ozc2RsIcNmL4Itl7XlJfzkMPmgYzfep+Iy7YQtO7YXFcnL6QAJ+FL809Bhbm7w+UrVh1GjJa9pP
	K9nvkYr1nCvGXNRSCw5+moBmAihltdV0CduygKyt8TaNmzSRO6irNvDBra7bp6/sw/nvRxmfmro
	qzr8F7bDagU5s1Q8ZiqhFexncEG20oSDNkneZnY9PMSdy/tqUKnSChccnppqZRkHnCc4eI69lg9
	76iCyLG47X2xUvBEQUepK23Tf+/WhQeJ3D1vydYO/Ir6b/qHcdGjRqIO//D0xbc+EhwzNKNCcYC
	ifdEkb9ereOhISVFuAPbCazqs68Gj4a9xydboE2kf57W9wg==
X-Received: by 2002:a17:90b:5608:b0:3b4:12a9:2d8 with SMTP id 98e67ed59e1d1-3b5e056752emr8504204a91.2.1796643819697;
        Mon, 07 Dec 2026 03:43:39 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166c7c72sm7574903a91.3.2026.12.07.03.43.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:43:39 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Shengjiu Wang <shengjiu.wang@nxp.com>,
	Xiubo Li <Xiubo.Lee@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Fabio Estevam <festevam@gmail.com>,
	Nicolin Chen <nicoleotsuka@gmail.com>,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/2] ASoC: fsl: fsl_aud2htx: Simplify resource management and error handling
Date: Mon,  7 Dec 2026 18:43:20 +0700
Message-ID: <20261207114322.491638-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

Use devm_pm_runtime_enable() to handle runtime PM cleanup
automatically and simplify probe error handling.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: fsl: fsl_aud2htx: Use devm_pm_runtime_enable()
  ASoC: fsl: aud2htx: Simplify probe error handling

 sound/soc/fsl/fsl_aud2htx.c | 35 ++++++++++-------------------------
 1 file changed, 10 insertions(+), 25 deletions(-)

-- 
2.43.0


